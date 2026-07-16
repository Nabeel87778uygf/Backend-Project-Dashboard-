const   express         = require('express'),
        router          = express.Router();
        
const { DepartmentController } = require('../../controllers');


router.post('/list', async(req, res)=>{
  return DepartmentController.tabelData(req,res);
})

// #department List
router.get('/list',async(req, res)=>{
  return DepartmentController.departmentList(req, res);
} );

// #department Add 
router.post('/add', async(req, res)=>{
  return DepartmentController.departmentAdd(req, res);
})

// #department update 
router.post('/update', async(req, res)=>{
  return DepartmentController.departmentUpdate(req, res);
})


module.exports = router;