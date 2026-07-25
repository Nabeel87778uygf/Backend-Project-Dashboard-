var express = require('express'),
    // MIDDLEWARES
    { isAdminAuth } = require("../../middleware/auth/admin_auth"),
    router = express.Router();

const baseUrl = '/ap';

// ROUTES
// #IMPORT
const login = require('./login'),
    dashboard = require('./dashboard'),
    setting = require('./setting'),
    general = require('./general'),
    // category                = require('./category'),
    feedback = require('./feedback'),
    profile = require("./profile"),
    rbac = require('./rbac'),
    page = require('./page'),
    department = require('./department'),
    product = require('./products'),
    downloadImageFromUrl = require('./download-image-from-url');




// #USE
router.use(`${baseUrl}/auth`, login);
router.use(`${baseUrl}/home`, isAdminAuth, dashboard);
router.use(`${baseUrl}/general-setting`, isAdminAuth, setting);
router.use(`${baseUrl}/general`, isAdminAuth, general);
// router.use(`${baseUrl}/category`,isAdminAuth, category);
router.use(`${baseUrl}/feedback`, isAdminAuth, feedback);
router.use(`${baseUrl}/rbac`, isAdminAuth, rbac);
router.use(`${baseUrl}/profile`, isAdminAuth, profile);
router.use(`${baseUrl}/page`, isAdminAuth, page);
router.use(`${baseUrl}/department`, isAdminAuth, department);
router.use(`${baseUrl}/product`, isAdminAuth, product);
router.use(`${baseUrl}/download-image-from-url`, downloadImageFromUrl);

module.exports = router;