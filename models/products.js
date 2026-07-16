const sequelize = require('../config/dbconfig');
const Sequelize = require('sequelize');
const { DataTypes } = Sequelize;

const Products = sequelize.define('products', {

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

    description: {
        type: DataTypes.TEXT,
        allowNull: true
    },

    categories_id: {
        type: DataTypes.INTEGER,
        allowNull: false
    },

    price: {
        type: DataTypes.DECIMAL(10, 2),
        allowNull: false
    },

    is_Applied: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 0
    },

    status: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 1
    },

    isDenied: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 0
    },

    user_ID: {
        type: DataTypes.INTEGER,
        allowNull: false
    }

}, {
    freezeTableName: true
});

module.exports = Products;