const   express         = require('express'),
        router          = express.Router();
const { DownloadImageFromUrlController } = require("../../controllers")
// POIs data
router.post('/pois', async(req, res) => {
    return DownloadImageFromUrlController.getPois(req, res);
})

module.exports = router;