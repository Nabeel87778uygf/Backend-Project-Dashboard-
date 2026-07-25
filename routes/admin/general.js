const express = require('express'),
    { Sequelize, Op, Model, DataTypes, QueryTypes } = require("sequelize"),
    router = express.Router();


const sequelize = require('../../config/dbconfig');

const { activityLogsSave } = require('../../modules/activity-logs');


// get table name 
const getTable = async (table) => {
    const tables = [
        'menus',
        'roles',
        'role_menus',
        'users',
        'pages',
        'products',
        'product_categories',
        'product_media',

    ];
    for (let item in tables) {
        if (tables[item] == table) {
            return tables[item];
        } continue;
    }
    return false;
}

// edit record
router.post('/edit/record', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {

                return res.send({ success: true, message: `Record found.`, data: record[0] });
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})


// soft delete record
router.post('/delete/record', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                if (record[0] && record[0].isDeleted != undefined) {
                    let isDelete = await record[0].isDelete ? 0 : 1;
                    const [results, metadata] = await sequelize.query(`UPDATE ${TableFound} SET isDeleted = ${isDelete} WHERE id = ${id}`);
                    if (results) {
                        /**********************Activity Logs****************************************** */
                        activityLogsSave(req, action = "delete", detail = `ID = ${id} record has been deleted from ${TableFound}.`)
                        /**********************./Activity Logs**************************************** */
                        return res.send({ success: true, message: `Record has been deleted successfully.` });
                    }
                } else {
                    const [results, metadata] = await sequelize.query(`DELETE FROM ${TableFound} WHERE id = ${id}`);
                    if (results) {
                        /**********************Activity Logs****************************************** */
                        activityLogsSave(req, action = "delete", detail = `ID = ${id} record has been deleted from ${TableFound}.`)
                        /**********************./Activity Logs**************************************** */
                        return res.send({ success: true, message: `Record has been deleted successfully.` });
                    }
                }
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})

// hard delete record
router.post('/delete/record/hard', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                const [results, metadata] = await sequelize.query(`DELETE FROM ${TableFound} WHERE id = ${id}`);
                if (results) {
                    /**********************Activity Logs****************************************** */
                    activityLogsSave(req, action = "delete", detail = `ID = ${id} record has been hard deleted from ${TableFound}.`)
                    /**********************./Activity Logs**************************************** */
                    return res.send({ success: true, message: `Record has been deleted successfully.` });
                }
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})


// change status
router.post('/status/change', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                let isActive = await record[0].status ? 0 : 1;
                const [results, metadata] = await sequelize.query(`UPDATE ${TableFound} SET status = ${isActive} WHERE id = ${id}`);
                if (results) {
                    /**********************Activity Logs****************************************** */
                    activityLogsSave(req, action = "update", detail = `ID = ${id} record status has been changed to ${isActive} from ${TableFound}.`)
                    /**********************./Activity Logs**************************************** */
                    return res.send({ success: true, message: `Record status has been changed.` });
                }
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})

// change feature
router.post('/feature/change', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                let isFeatured = await record[0].is_featured ? 0 : 1;
                const [results, metadata] = await sequelize.query(`UPDATE ${TableFound} SET is_featured = ${isFeatured} WHERE id = ${id}`);
                if (results) {
                    /**********************Activity Logs****************************************** */
                    activityLogsSave(req, action = "update", detail = `ID = ${id} record is_feature changed to ${isFeatured} from ${TableFound}.`)
                    /**********************./Activity Logs**************************************** */
                    return res.send({ success: true, message: `Record status has been changed.` });
                }
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})

// change top status
router.post('/top-status', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                let isTop = await record[0].is_top ? 0 : 1;
                const [results, metadata] = await sequelize.query(`UPDATE ${TableFound} SET is_top = ${isTop} WHERE id = ${id}`);
                if (results) {
                    /**********************Activity Logs****************************************** */
                    activityLogsSave(req, action = "update", detail = `ID = ${id} record is_top status changed to ${isTop} from ${TableFound}.`)
                    /**********************./Activity Logs**************************************** */
                    return res.send({ success: true, message: `Record status has been changed.` });
                }
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})

//view record
router.post('/view/record', async (req, res) => {
    let { id, source_table } = req.body;
    try {
        let TableFound = await getTable(source_table);
        if (TableFound && id) {
            const record = await sequelize.query(`SELECT * FROM ${TableFound} WHERE id = ${id}`, { type: QueryTypes.SELECT });
            if (record && record.length > 0) {
                console.log(record)
                return res.send({ success: true, message: `Record found.`, data: record[0] });
            }
        }
    } catch (err) {
        return res.send({ success: false, message: `${err}` });
    }
})




module.exports = router;