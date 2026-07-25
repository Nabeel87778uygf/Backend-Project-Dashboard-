const express = require("express");
const router = express.Router();
console.log("Product Media Routes Loaded");
const {
    ProductMediaSiteController
} = require("../../controllers");

// Get All Product 
router.get("/", ProductMediaSiteController.getAllProduct);

// Get Single Product
router.get("/:id", ProductMediaSiteController.getProductById);

// Create Product 
router.post("/", ProductMediaSiteController.createProduct);

// Update Product 
router.put("/:id", ProductMediaSiteController.updateProduct);

// Delete Product
router.delete("/:id", ProductMediaSiteController.deleteProduct);


module.exports = router; 