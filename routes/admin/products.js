const express = require('express');
const router = express.Router();
const productController = require('../../controllers/admin/products');

router.get('/list', productController.ProductList);
router.post('/list-data', productController.Productlist);
router.get('/view/:id', productController.ProductView);
router.get('/add', productController.productFormPage);
router.post('/add', productController.addProduct);
router.post('/update', productController.updateProduct);
router.post('/delete', productController.deleteProduct);
router.post('/approve', productController.approveProduct);
router.post('/change-status', productController.changeProductStatus);
router.post('/update-media', productController.updateProductMedia);
router.post('/delete-media', productController.deleteProductMedia);
router.get('/detail', productController.getProductDetail);

module.exports = router;