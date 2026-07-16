const express = require("express");
const router = express.Router();
const {
    ProductMediaSiteController
} = require("../../controllers");

// Get All Product MediaSiteController
router.get("/", ProductMediaSiteController.getAllProductMedia);

// Get Single Product Media
router.get("/:id", ProductMediaSiteController.getProductMediaById);

// Create Product Media
router.post("/", ProductMediaSiteController.createProductMedia);

// Update Product Media
router.put("/:id", ProductMediaSiteController.updateProductMedia);

// Delete Product Media
router.delete("/:id", ProductMediaSiteController.deleteProductMedia);


module.exports = router; 