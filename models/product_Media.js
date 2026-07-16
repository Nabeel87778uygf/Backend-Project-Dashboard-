const sequelize = require('../config/dbconfig');
const Sequelize = require('sequelize');
const Products = require('./products');
const { DataTypes } = Sequelize;

const ProductMedia = sequelize.define('product_media', {

    id: {
        type: DataTypes.INTEGER,
        autoIncrement: true,
        allowNull: false,
        primaryKey: true
    },

    product_id: {
        type: DataTypes.INTEGER,
        allowNull: false
    },

    type: {
        type: DataTypes.ENUM('image', 'video'),
        allowNull: false
    }

}, {
    freezeTableName: true
});

// Relationships
Products.hasMany(ProductMedia, {
    foreignKey: 'product_id',
    as: 'product_media'
});

ProductMedia.belongsTo(Products, {
    foreignKey: 'product_id',
    as: 'product'
});

module.exports = ProductMedia;