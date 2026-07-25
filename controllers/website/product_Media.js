const ProductMedia = require('../../models/product_Media');
const Products = require('../../models/products');

// Get All Product Media
exports.getAllProduct = async (req, res) => {

    try {

        const media = await ProductMedia.findAll({
            include: [{
                model: Products,
                as: 'product'
            }],
            order: [['id', 'DESC']]
        });

        return res.status(200).json({
            success: true,
            data: media
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Get Single Product Media
exports.getProductById = async (req, res) => {

    try {

        const media = await ProductMedia.findByPk(req.params.id, {
            include: [{
                model: Products,
                as: 'product'
            }]
        });

        if (!media) {

            return res.status(404).json({
                success: false,
                message: "Media not found."
            });

        }

        return res.status(200).json({
            success: true,
            data: media
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Create Product Media
exports.createProduct = async (req, res) => {

    console.log("✅ POST /api/product-media HIT");
    try {

        const {
            product_id,
            type
        } = req.body;

        if (!product_id || !type) {

            return res.status(400).json({
                success: false,
                message: "Product ID and Type are required."
            });

        }

        const product = await Products.findByPk(product_id);

        if (!product) {

            return res.status(404).json({
                success: false,
                message: "Product not found."
            });

        }

        const media = await ProductMedia.create({
            product_id,
            type
        });

        return res.status(201).json({
            success: true,
            message: "Product media created successfully.",
            data: media
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Update Product Media
exports.updateProduct = async (req, res) => {

    try {

        const media = await ProductMedia.findByPk(req.params.id);

        if (!media) {

            return res.status(404).json({
                success: false,
                message: "Media not found."
            });

        }

        await media.update(req.body);

        return res.status(200).json({
            success: true,
            message: "Product media updated successfully.",
            data: media
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Delete Product Media
exports.deleteProduct = async (req, res) => {

    try {

        const media = await ProductMedia.findByPk(req.params.id);

        if (!media) {

            return res.status(404).json({
                success: false,
                message: "Media not found."
            });

        }

        await media.destroy();

        return res.status(200).json({
            success: true,
            message: "Product media deleted successfully."
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};