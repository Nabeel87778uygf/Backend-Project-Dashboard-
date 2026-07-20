const Products = require('../../models/products');
const ProductMedia = require('../../models/product_Media');

// Get All Products
exports.getProducts = async (req, res) => {
    try {

        const products = await Products.findAll({
            include: [
                {
                    model: ProductMedia,
                    as: "product_media"
                }
            ],

            order: [['id', 'DESC']]
        });

        return res.status(200).json({
            success: true,
            data: products,
            message: "All products fetched successfully"
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }
};

// Get Single Product
exports.getProductById = async (req, res) => {

    try {

        const product = await Products.findByPk(req.params.id, {

            include: [
                {
                    model: ProductMedia,
                    as: "product_media"
                }
            ],
        })

        if (!product) {

            return res.status(404).json({
                success: false,
                message: "Product not found"
            });

        }

        return res.status(200).json({
            success: true,
            data: product
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Create Product
exports.createProduct = async (req, res) => {

    try {

        const {
            name,
            description,
            categories_id,
            price,
            user_ID
        } = req.body;

        if (!name || !categories_id || !price || !user_ID) {

            return res.status(400).json({
                success: false,
                message: "Required fields are missing."
            });

        }

        const product = await Products.create({

            name,
            description,
            categories_id,
            price,
            user_ID,
            is_Approved: 0,
            status: 1,
            isDenied: 0

        });

        return res.status(201).json({
            success: true,
            message: "Product created successfully.",
            data: product
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Update Product
exports.updateProduct = async (req, res) => {

    try {

        const product = await Products.findByPk(req.params.id);

        if (!product) {

            return res.status(404).json({
                success: false,
                message: "Product not found"
            });

        }

        await product.update(req.body);

        return res.status(200).json({
            success: true,
            message: "Product updated successfully.",
            data: product
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Delete Product
exports.deleteProduct = async (req, res) => {

    try {

        const product = await Products.findByPk(req.params.id);

        if (!product) {

            return res.status(404).json({
                success: false,
                message: "Product not found"
            });

        }

        await product.destroy();

        return res.status(200).json({
            success: true,
            message: "Product deleted successfully."
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};