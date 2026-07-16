const express = require("express");
const router = express.Router();


const baseUrl = "/api";

// #USE
router.use(`${baseUrl}/products`, require("./products"));
router.use(`${baseUrl}/product-category`, require("./product_Category"));
router.use(`${baseUrl}/product-media`, require("./product_Media"));

module.exports = router;