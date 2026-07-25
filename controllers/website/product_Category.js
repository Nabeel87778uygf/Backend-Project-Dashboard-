const ProductCategory = require('../../models/product_category');


// Get All Categories

exports.getCategories = async (req, res) => {

    try {

        const categories = await ProductCategory.findAll({
            where: {
                is_deleted: 0,
                status: 1,
            },
            order: [['id', 'DESC']]
        });

        return res.status(200).json({
            success: true,
            data: categories
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Get Category By ID
exports.getCategoryById = async (req, res) => {

    try {

        const category = await ProductCategory.findByPk(req.params.id);

        if (!category) {

            return res.status(404).json({
                success: false,
                message: "Category not found."
            });

        }

        return res.status(200).json({
            success: true,
            data: category
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Create Category
exports.createCategory = async (req, res) => {

    try {

        const { name } = req.body;

        if (!name) {

            return res.status(400).json({
                success: false,
                message: "Category name is required."
            });

        }

        const exists = await ProductCategory.findOne({
            where: {
                name,
                is_deleted: 0
            }
        });

        if (exists) {

            return res.status(400).json({
                success: false,
                message: "Category already exists."
            });

        }

        const category = await ProductCategory.create({
            name
        });

        return res.status(201).json({
            success: true,
            message: "Category created successfully.",
            data: category
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Update Category
exports.updateCategory = async (req, res) => {

    try {

        const category = await ProductCategory.findByPk(req.params.id);

        if (!category) {

            return res.status(404).json({
                success: false,
                message: "Category not found."
            });

        }

        await category.update(req.body);

        return res.status(200).json({
            success: true,
            message: "Category updated successfully.",
            data: category
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};

// Delete Category (Soft Delete)
exports.deleteCategory = async (req, res) => {

    try {

        const category = await ProductCategory.findByPk(req.params.id);

        if (!category) {

            return res.status(404).json({
                success: false,
                message: "Category not found."
            });

        }

        await category.update({
            is_deleted: 1
        });

        return res.status(200).json({
            success: true,
            message: "Category deleted successfully."
        });

    } catch (error) {

        console.log(error);

        return res.status(500).json({
            success: false,
            message: "Internal Server Error"
        });

    }

};