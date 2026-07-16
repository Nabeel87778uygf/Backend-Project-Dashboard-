const express = require("express");
const router = express.Router();

const {
    ProductCategorySiteController
} = require("../../controllers");

// Get All Categories
router.get("/", ProductCategorySiteController.getCategories);

// Get Category By ID
router.get("/:id", ProductCategorySiteController.getCategoryById);

// Create Category
router.post("/", ProductCategorySiteController.createCategory);

// Update Category
router.put("/:id", ProductCategorySiteController.updateCategory);

// Delete Category (Soft Delete)
router.delete("/:id", ProductCategorySiteController.deleteCategory);


module.exports = router;