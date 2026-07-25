const sequelize = require('../config/dbconfig');
const Sequelize = require('sequelize');
const { DataTypes } = Sequelize;

// const ProductCategory = require('./product_Category'); // import after define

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

    // Admin approval status
    is_Approved: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 0 // 0 = Pending, 1 = Approved
    },

    status: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 1 // 0 means inActive and 1 means active
    },

    isDenied: {
        type: DataTypes.TINYINT,
        allowNull: false,
        defaultValue: 0 // 0 = Not Denied, 1 = Denied
    },

    user_ID: {
        type: DataTypes.INTEGER,
        allowNull: false
    }

}, {
    freezeTableName: true
});


// ✅ Add association here


// Products.belongsTo(ProductCategory, {
//     foreignKey: 'categories_id',
//     as: 'productCategory'
// });

module.exports = Products;