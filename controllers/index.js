const ProductMedia = require('../models/product_Media')
const DashboardController = require('./admin/dashboard')
const FeedBackController = require('./admin/feedback')
const LoginController = require('./admin/login')
const PageController = require('./admin/page')
const ProfileController = require("./admin/profile")
const RbacController = require('./admin/rbac')
const SettingController = require('./admin/setting')

// Website Controllers
const ProductCategorySiteController = require('./website/product_Category');
const ProductMediaSiteController = require('./website/product_Media');
const ProductSiteController = require('./website/products');

// Admin Panel Controllers
const ProductController = require('./admin/products');

// WEBSITE APIs Controller
// const SiteApiLoginController = require('./site-api/login')
// const SiteApiHomeController = require('./site-api/home')
// const SiteApiMenuController = require('./site-api/menu')
// const SiteApiDetailController = require('./site-api/detail')
// const SiteApiLikeCommentController = require('./site-api/like_comment')
// const SiteApiVisitKpController = require('./site-api/visitkp')
// const SiteApiPageController = require('./site-api/page')
// const SiteApiUserController = require('./site-api/user')
// const SiteApiTourPlannerController = require('./site-api/tour-planner')
// const SiteApiResultController = require('./site-api/result')
// const SiteApiWarningController = require('./site-api/warning')
// const SiteApiTouristController = require('./site-api/tourist')




module.exports = {
    /**Admin Panel Controllers */
    DashboardController,
    FeedBackController,
    LoginController,
    PageController,
    ProfileController,
    RbacController,
    SettingController,
    ProductController,

    /**Site Apis Controllers */
    // SiteApiLoginController,
    // SiteApiHomeController,
    // SiteApiMenuController,
    // SiteApiDetailController,
    // SiteApiVisitKpController,
    // SiteApiPageController,
    // SiteApiUserController,
    // SiteApiLikeCommentController,
    // SiteApiTourPlannerController,
    // SiteApiResultController,
    // SiteApiWarningController,
    // SiteApiTouristController,

    /** Website API Controllers */
    ProductCategorySiteController,
    ProductMediaSiteController,
    ProductSiteController


};