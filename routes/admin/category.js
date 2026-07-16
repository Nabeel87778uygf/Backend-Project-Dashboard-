const express = require('express'),
    router = express.Router();

const { CategoryController } = require('../../controllers/product/product_Category.controller');

router.post('/:type', async (req, res) => {
    return CategoryController.tabelData(req, res);
})

// #distt Category List
router.get('/district', async (req, res) => {
    return CategoryController.disttCategoryList(req, res);
});

// #distt add
router.post('/district/add', async (req, res) => {
    return CategoryController.disttCategoryAdd(req, res);
});

// #distt update
router.post('/district/update', async (req, res) => {
    return CategoryController.disttCategoryUpdate(req, res);
});

// #Attraction Category List
router.get('/attraction', async (req, res) => {
    return CategoryController.attractionCategoryList(req, res);
});

// #Attraction add
router.post('/attraction/add', async (req, res) => {
    return CategoryController.attractionCategoryAdd(req, res);
});

// #Attraction update
router.post('/attraction/update', async (req, res) => {
    return CategoryController.attractionCategoryUpdate(req, res);
});


// #POI Category List
router.get('/poi', async (req, res) => {
    return CategoryController.poiCategoryList(req, res);
});

// #POI add
router.post('/poi/add', async (req, res) => {
    return CategoryController.poiCategoryAdd(req, res);
});

// #POI update
router.post('/poi/update', async (req, res) => {
    return CategoryController.poiCategoryUpdate(req, res);
});


// #warning Category List
router.get('/warning', async (req, res) => {
    return CategoryController.warningCategoryList(req, res);
});

// #warning add
router.post('/warning/add', async (req, res) => {
    return CategoryController.warningCategoryAdd(req, res);
});

// #warning update
router.post('/warning/update', async (req, res) => {
    return CategoryController.warningCategoryUpdate(req, res);
});


module.exports = router;