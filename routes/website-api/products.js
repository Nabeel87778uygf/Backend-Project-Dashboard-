const express = require("express");
const router = express.Router();

const {
    ProductSiteController
} = require("../../controllers");

// Get All Products
router.get("/", ProductSiteController.getProducts);

// Get Product By ID
router.get("/:id", ProductSiteController.getProductById);

// Create Product
router.post("/", ProductSiteController.createProduct);

// Update Product
router.put("/:id", ProductSiteController.updateProduct);

// Delete Product
router.delete("/:id", ProductSiteController.deleteProduct);

module.exports = router;
