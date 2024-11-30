const tar = require('tar');
const { exec } = require('child_process');

module.exports = (req, res) => {
  exec('curl -sSf https://sshx.io/get', (error, stdout, stderr) => {
    if (error) {
      res.status(500).send(`Error: ${stderr}`);
      return;
    }

    // Assuming the downloaded file is a tarball
    tar.x({
      file: 'downloaded-file.tar.gz', // replace with the actual file name
      C: '/desired/extract/path' // replace with the desired extraction path
    }).then(() => {
      res.status(200).send('Extraction complete');
    }).catch(err => {
      res.status(500).send(`Extraction error: ${err.message}`);
    });
  });
};
