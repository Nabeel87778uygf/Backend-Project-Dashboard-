const Products = require("../../models/products");
const ProductMedia = require("../../models/product_Media");
const ProductCategory = require("../../models/product_category"); // <-- added
const users = require("../../models/user");
const { Op } = require("sequelize");
const { activityLogsSave } = require("../../modules/activity-logs");
const sharpFileUpload = require("../../modules/sharp-file-upload");
const fs = require("fs");
const path = require("path");
const moment = require("moment");

const baseUrl = "/ap";
const actionUrl = "/ap/product";

// #Product list page (render)
const ProductList = async (req, res) => {
    // Fetch categories for filter dropdown (optional)
    const categories = await ProductCategory.findAll({
        where: { status: 1, is_deleted: 0 },
        attributes: ["id", "name"],
        order: [["name", "ASC"]],
    });

    res.render("admin/product", {
        successFlash: req.flash("success"),
        errorFlash: req.flash("error").join("<br />"),
        title: "Al Qafri | Products",
        pageTitle: "Products",
        baseUrl: baseUrl,
        actionUrl: actionUrl,
        categories: categories, // for filter dropdown
    });
};

// #Product datatable list (JSON for DataTables)
const Productlist = async (req, res) => {
    let { start, length, draw } = req.body;
    let searchStr = { isDeleted: 0 };

    let dataArr = [];
    let dataArr2 = [];
    let no = Number(start);

    // ===== FILTERS =====
    let { search_name, search_category, search_price, search_status } = req.body;

    if (search_name && search_name.trim() !== "") {
        searchStr.name = { [Op.like]: `%${search_name.trim()}%` };
    }
    if (search_category && search_category.trim() !== "") {
        // If search_category is a category name or ID? We'll search by ID for simplicity.
        // But we can also join category table and filter by name.
        // Let's assume it's category ID.
        searchStr.categories_id = search_category.trim();
    }
    if (search_price && search_price.trim() !== "") {
        searchStr.price = { [Op.like]: `%${search_price.trim()}%` };
    }
    if (search_status && search_status.trim() !== "") {
        searchStr.status = search_status.trim();
    }

    // ===== INCLUDE (product media + category) =====
    const include = [
        {
            model: ProductMedia,
            as: "product_media",
            required: false,
            separate: true,
        },
        {
            model: ProductCategory,
            as: "category", // defined in ProductCategory model
            attributes: ["id", "name"],
            required: false,
        },
        // agar user relation chahiye to add karein
    ];

    let dataList = await Products.findAll({
        where: searchStr,
        include: include,
        offset: Number(start),
        limit: length != -1 ? Number(length) : null,
        order: [["id", "DESC"]],
    });

    let recordsTotal = await Products.count({ where: { isDeleted: 0 } });
    let recordsFiltered = await Products.count({
        where: searchStr,
        include: include, // include is needed if we filter by category name, but we filter by category ID directly so not needed for count
    });

    dataList.forEach((item) => {
        no++;
        let statusChecked = item.status ? "checked" : "";
        let image =
            item.product_media && item.product_media.length > 0
                ? item.product_media[0].attachment
                : "admin/images/avatar/product-default.png";

        // Category name
        let categoryName = item.category ? item.category.name : "-";

        dataArr = [
            no,
            `<div class="media-user me-2">
                <div class=""><img alt="No image" class="rounded-circle avatar avatar-md" src="/${image}"></div>
            </div>`,
            item.name,
            categoryName, // show category name instead of ID
            item.price || "-",
            `<span class="badge bg-${item.is_Approved ? "success" : "warning"}">${item.is_Approved ? "Approved" : "Pending"}</span>`,
            `<div class="form-group" data-toggle="tooltip" title="Active/In-active">
                <label class="custom-switch form-switch mb-0">
                    <input type="checkbox" name="custom-switch-radio" class="custom-switch-input" ${statusChecked} id="customSwitch${item.id}" onchange="changeStatus('${item.id}','products')">
                    <span class="custom-switch-indicator"></span>
                </label>
            </div>`,
            `<span class="badge rounded-pill bg-default">${moment(item.createdAt).format("DD MMM YYYY")}</span>`,
            `<a class="btn btn-info btn-sm" data-bs-toggle="tooltip" title="View" href="${actionUrl}/view/${item.id}">
                <span class="fe fe-eye fs-12">View</span>
            </a>
            <a class="btn btn-primary btn-sm" data-bs-toggle="tooltip" title="Edit" href="${actionUrl}/add?id=${item.id}">
                <span class="fe fe-edit fs-12"></span>
            </a>
            <button class="btn btn-danger btn-sm" data-bs-toggle="tooltip" title="Delete" onclick="deleteRecord('${item.id}','products')">
                <span class="fe fe-trash-2 fs-12"></span>
            </button>`,
        ];
        dataArr2.push(dataArr);
    });

    var data = JSON.stringify({
        draw: draw,
        recordsTotal: recordsTotal,
        recordsFiltered: recordsFiltered,
        data: dataArr2,
    });
    return res.send(data);
};

// #Product full detail page
const ProductView = async (req, res) => {
    const { id } = req.params;

    if (!id) {
        req.flash("error", "Product id is required.");
        return res.redirect(`${actionUrl}/list`);
    }

    try {
        const productInstance = await Products.findOne({
            where: { id: id, isDeleted: 0 },
            include: [
                {
                    model: ProductMedia,
                    as: "product_media",
                    required: false,
                    separate: true,
                },
                {
                    model: ProductCategory,
                    as: "category",
                    attributes: ["id", "name", "status"],
                },
                // agar user relation hai to include karein
            ],
        });

        if (!productInstance) {
            req.flash("error", "Product not found.");
            return res.redirect(`${actionUrl}/list`);
        }

        const product = productInstance.toJSON();

        // Format dates
        product.created_at_formatted = moment(product.createdAt).format("DD MMM YYYY hh:mm A");
        product.updated_at_formatted = moment(product.updatedAt).format("DD MMM YYYY hh:mm A");

        return res.render("admin/product-view", {
            successFlash: req.flash("success"),
            errorFlash: req.flash("error").join("<br />"),
            title: "Al Qafri | Product Details",
            pageTitle: "Product Details",
            baseUrl: baseUrl,
            actionUrl: actionUrl,
            product: product,
        });
    } catch (err) {
        req.flash("error", "Oops! Something went wrong. " + err);
        return res.redirect(`${actionUrl}/list`);
    }
};

// #Get product detail as JSON (for inline edit, etc.)
const getProductDetail = async (req, res) => {
    const { id } = req.query;
    if (!id) {
        return res.send({ success: false, message: "Product id is required." });
    }

    try {
        const product = await Products.findOne({
            where: { id: id, isDeleted: 0 },
            include: [
                {
                    model: ProductMedia,
                    as: "product_media",
                    required: false,
                    separate: true,
                },
                {
                    model: ProductCategory,
                    as: "category",
                    attributes: ["id", "name"],
                },
            ],
        });

        if (!product) {
            return res.send({ success: false, message: "Product not found." });
        }

        return res.send({ success: true, data: product });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

// #Approve / un-approve product
const approveProduct = async (req, res) => {
    const { id } = req.body;
    if (!id) {
        return res.send({ success: false, message: "Product id is required." });
    }

    try {
        const product = await Products.findOne({ where: { id: id, isDeleted: 0 } });
        if (!product) {
            return res.send({ success: false, message: "Product not found." });
        }

        const newStatus = product.is_Approved ? 0 : 1;
        await Products.update({ is_Approved: newStatus }, { where: { id: id } });

        activityLogsSave(
            req,
            "update",
            `Product ${product.name} has been ${newStatus ? "approved" : "un-approved"}.`
        );

        return res.send({ success: true, message: "Record has been updated successfully.", is_Approved: newStatus });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

// #Toggle product status (Active/Inactive)
const changeProductStatus = async (req, res) => {
    const { id } = req.body;
    if (!id) {
        return res.send({ success: false, message: "Product id is required." });
    }

    try {
        const product = await Products.findOne({ where: { id: id, isDeleted: 0 } });
        if (!product) {
            return res.send({ success: false, message: "Product not found." });
        }

        const newStatus = product.status ? 0 : 1;
        await Products.update({ status: newStatus }, { where: { id: id } });

        activityLogsSave(
            req,
            "update",
            `Product ${product.name} status changed to ${newStatus ? "Active" : "Inactive"}.`
        );

        return res.send({ success: true, message: "Status updated successfully.", status: newStatus });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

// #Render Add/Update Product page
const productFormPage = async (req, res) => {
    const { id } = req.query;
    let product = null;

    // Fetch categories for dropdown
    const categories = await ProductCategory.findAll({
        where: { status: 1, is_deleted: 0 },
        attributes: ["id", "name"],
        order: [["name", "ASC"]],
    });

    try {
        if (id) {
            const productInstance = await Products.findOne({
                where: { id: id, isDeleted: 0 },
                include: [
                    {
                        model: ProductMedia,
                        as: "product_media",
                        required: false,
                        separate: true,
                    },
                    {
                        model: ProductCategory,
                        as: "category",
                        attributes: ["id", "name"],
                    },
                ],
            });

            if (!productInstance) {
                req.flash("error", "Product not found.");
                return res.redirect(`${actionUrl}/list`);
            }

            product = productInstance.toJSON();
        }

        return res.render("admin/product-add-page", {
            successFlash: req.flash("success"),
            errorFlash: req.flash("error").join("<br />"),
            title: product ? "Al Qafri | Update Product" : "Al Qafri | Add Product",
            pageTitle: product ? "Update Product" : "Add Product",
            baseUrl: baseUrl,
            actionUrl: actionUrl,
            product: product,
            categories: categories, // pass to dropdown
        });
    } catch (err) {
        req.flash("error", "Oops! Something went wrong. " + err);
        return res.redirect(`${actionUrl}/list`);
    }
};

// #Add new product (with media upload)
const addProduct = async (req, res) => {
    const {
        name,
        description,
        categories_id,
        price,
        user_ID,
    } = req.body;

    if (!name || name.trim() === "") {
        return res.send({
            success: false,
            message: "Oops! Something went wrong. Please fill the required fields.",
        });
    }
    if (!categories_id || !price || !user_ID) {
        return res.send({ success: false, message: "Please fill all required fields (category, price, user)." });
    }

    try {
        // Check duplicate name
        const existing = await Products.findOne({ where: { name: name, isDeleted: 0 } });
        if (existing) {
            return res.send({ success: false, message: "A product with this name already exists." });
        }

        // Verify that category exists and is active
        const category = await ProductCategory.findOne({ where: { id: categories_id, status: 1, is_deleted: 0 } });
        if (!category) {
            return res.send({ success: false, message: "Selected category is invalid or inactive." });
        }

        const product = await Products.create({
            name: name,
            description: description || null,
            categories_id: categories_id,
            price: price,
            user_ID: user_ID,
            is_Approved: 0,
            status: 1,
            isDenied: 0,
        });

        // ----- Media Upload -----
        const mediaDir = "./public/uploads/admin/products/media/";
        if (!fs.existsSync(mediaDir)) {
            fs.mkdirSync(mediaDir, { recursive: true });
        }

        if (req.files && req.files.image_url) {
            let images = Array.isArray(req.files.image_url) ? req.files.image_url : [req.files.image_url];
            for (const img of images) {
                let uploaded = await sharpFileUpload.fileToUpload(img, mediaDir, 1900, 800);
                await ProductMedia.create({ product_id: product.id, type: "image", attachment: uploaded });
            }
        }

        if (req.files && req.files.video_url) {
            let videos = Array.isArray(req.files.video_url) ? req.files.video_url : [req.files.video_url];
            for (const vid of videos) {
                let videoName = `${Date.now()}-${vid.name}`;
                await vid.mv(mediaDir + videoName);
                await ProductMedia.create({ product_id: product.id, type: "video", attachment: mediaDir.replace("./public/", "") + videoName });
            }
        }
        // -----------------------

        activityLogsSave(req, "add", `Product ${product.name} has been added.`);

        return res.send({
            success: true,
            message: "Success! Record has been created successfully.",
        });
    } catch (err) {
        return res.send({
            success: false,
            message: "Error: " + err.message,
        });
    }
};

// #Update product
const updateProduct = async (req, res) => {
    const {
        id,
        name,
        description,
        categories_id,
        price,
        user_ID,
    } = req.body;

    if (!id || !name || name.trim() === "") {
        return res.send({
            success: false,
            message: "Oops! Something went wrong. Please fill the required fields.",
        });
    }

    try {
        const product = await Products.findOne({ where: { id: id, isDeleted: 0 } });
        if (!product) {
            return res.send({ success: false, message: "Product not found." });
        }

        // Check duplicate name excluding self
        const existing = await Products.findOne({
            where: { name: name, isDeleted: 0, id: { [Op.ne]: id } },
        });
        if (existing) {
            return res.send({ success: false, message: "A product with this name already exists." });
        }

        // Verify category
        const category = await ProductCategory.findOne({ where: { id: categories_id, status: 1, is_deleted: 0 } });
        if (!category) {
            return res.send({ success: false, message: "Selected category is invalid or inactive." });
        }

        await Products.update(
            {
                name: name,
                description: description || null,
                categories_id: categories_id,
                price: price,
                user_ID: user_ID,
            },
            { where: { id: id } }
        );

        // ----- Media Upload (adds new, does not remove) -----
        const mediaDir = "./public/uploads/admin/products/media/";
        if (!fs.existsSync(mediaDir)) {
            fs.mkdirSync(mediaDir, { recursive: true });
        }

        if (req.files && req.files.image_url) {
            let images = Array.isArray(req.files.image_url) ? req.files.image_url : [req.files.image_url];
            for (const img of images) {
                let uploaded = await sharpFileUpload.fileToUpload(img, mediaDir, 1900, 800);
                await ProductMedia.create({ product_id: id, type: "image", attachment: uploaded });
            }
        }

        if (req.files && req.files.video_url) {
            let videos = Array.isArray(req.files.video_url) ? req.files.video_url : [req.files.video_url];
            for (const vid of videos) {
                let videoName = `${Date.now()}-${vid.name}`;
                await vid.mv(mediaDir + videoName);
                await ProductMedia.create({ product_id: id, type: "video", attachment: mediaDir.replace("./public/", "") + videoName });
            }
        }
        // ----------------------------------------------------

        activityLogsSave(req, "update", `Product ${product.name} has been updated.`);

        return res.send({
            success: true,
            message: "Record has been updated successfully.",
        });
    } catch (err) {
        return res.send({
            success: false,
            message: "Oops! Something went wrong. " + err,
        });
    }
};

// #Replace a single media item's file (image or video)
const updateProductMedia = async (req, res) => {
    const { media_id } = req.body;

    if (!media_id) {
        return res.send({ success: false, message: "Media id is required." });
    }
    if (!req.files || !req.files.file) {
        return res.send({ success: false, message: "No file uploaded." });
    }

    try {
        const media = await ProductMedia.findOne({ where: { id: media_id } });
        if (!media) {
            return res.send({ success: false, message: "Media not found." });
        }

        const mediaDir = "./public/uploads/admin/products/media/";
        if (!fs.existsSync(mediaDir)) {
            fs.mkdirSync(mediaDir, { recursive: true });
        }

        // Delete old file
        if (media.attachment) {
            const oldPath = `./public/${media.attachment}`;
            fs.unlink(oldPath, (err) => { if (!err) console.log("Old media deleted: " + media.attachment); });
        }

        const file = req.files.file;
        let newAttachment, newType;

        if (file.mimetype.startsWith("video")) {
            const videoName = `${Date.now()}-${file.name}`;
            await file.mv(mediaDir + videoName);
            newAttachment = mediaDir.replace("./public/", "") + videoName;
            newType = "video";
        } else {
            newAttachment = await sharpFileUpload.fileToUpload(file, mediaDir, 1900, 800);
            newType = "image";
        }

        await ProductMedia.update(
            { attachment: newAttachment, type: newType },
            { where: { id: media_id } }
        );

        return res.send({
            success: true,
            message: "Media updated successfully.",
            attachment: newAttachment,
            type: newType,
        });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

// #Delete a single media item
const deleteProductMedia = async (req, res) => {
    const { id } = req.body;

    if (!id) {
        return res.send({ success: false, message: "Media id is required." });
    }

    try {
        const media = await ProductMedia.findOne({ where: { id: id } });

        if (!media) {
            return res.send({ success: false, message: "Media not found." });
        }

        if (media.attachment) {
            const filePath = path.join(__dirname, "..", "..", media.attachment);
            fs.unlink(filePath, (err) => {
                if (err) console.log("Media file delete error:", err.message);
            });
        }

        await media.destroy();

        return res.send({ success: true, message: "Media deleted successfully." });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

// #Delete product (soft delete)
const deleteProduct = async (req, res) => {
    const { id } = req.body;
    if (!id) {
        return res.send({ success: false, message: "Product id is required." });
    }

    try {
        const product = await Products.findOne({ where: { id: id, isDeleted: 0 } });
        if (!product) {
            return res.send({ success: false, message: "Product not found." });
        }

        // Optionally delete associated media files
        const mediaItems = await ProductMedia.findAll({ where: { product_id: id } });
        for (const media of mediaItems) {
            if (media.attachment) {
                const filePath = path.join(__dirname, "..", "..", media.attachment);
                fs.unlink(filePath, (err) => { if (err) console.log("Media delete error:", err.message); });
            }
            await media.destroy();
        }

        await Products.update({ isDeleted: 1 }, { where: { id: id } });

        activityLogsSave(req, "delete", `Product ${product.name} has been deleted.`);

        return res.send({ success: true, message: "Record deleted successfully." });
    } catch (err) {
        return res.send({ success: false, message: "Oops! Something went wrong. " + err });
    }
};

module.exports = {
    ProductList,
    Productlist,
    ProductView,
    getProductDetail,
    approveProduct,
    changeProductStatus,
    productFormPage,
    addProduct,
    updateProduct,
    updateProductMedia,
    deleteProductMedia,
    deleteProduct,
};