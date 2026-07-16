const sequelize = require('../config/dbconfig');
const Sequelize = require('sequelize');
const Products = require('./products');
const { DataTypes } = Sequelize;

const ProductCategory = sequelize.define('product_category', {

    id: {
        type: DataTypes.INTEGER,
        autoIncrement: true,
        allowNull: false,
        primaryKey: true
    },

    name: {
        type: DataTypes.STRING(255),
        allowNull: false
    },

    status: {
        type: DataTypes.TINYINT(1),
        allowNull: false,
        defaultValue: 1
    },

    is_deleted: {
        type: DataTypes.TINYINT(1),
        allowNull: false,
        defaultValue: 0
    }

}, {
    freezeTableName: true
});


// Relationships (One Category -> Many Products)


ProductCategory.hasMany(Products, {
    foreignKey: 'categories_id',
    as: 'products'
});

Products.belongsTo(ProductCategory, {
    foreignKey: 'categories_id',
    as: 'category'
});

module.exports = ProductCategory;