const moment = require('moment');
const { Sequelize, Op, Model, DataTypes, QueryTypes } = require("sequelize");
const { numberToCommaSeparated } = require('../../modules/number-to-format');

const users = require('../../models/user');
const Page = require('../../models/page');

const baseUrl = '/ap';

// GET Total Counts
const getTotalCount = async (req, res) => {

    const systemUsersCount = await users.count({ where: { isDeleted: 0, user_type: 'admin' }});  
    const pagesCount = await Page.count({ where: { isDeleted: 0 } });
   
    return res.send({
        success: true,
        message: 'Response succeeded.',
        data: [           
            // { 
            //     title: "System Users",      
            //     icon: '<i class="fa fa-user-secret"></i>', 
            //     link: `${baseUrl}/rbac/system-users`,      
            //     total: await numberToCommaSeparated(systemUsersCount) 
            // },
           
            // { 
            //     title: "Pages",    
            //     icon: '<i class="fa fa-files-o"></i>', 
            //     link: `${baseUrl}/page/list`,   
            //      total: await numberToCommaSeparated(pagesCount) 
            // },           
        ]
    })
};

module.exports = {
    getTotalCount,   
};