const express = require('express');
const app = express();
const port = process.env.PORT || 3000;
const { exec } = require('child_process');

app.get('/', (req, res) => {
  res.send('Hello, Render!');
});

app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});

console.log('Executing SSHX command...');

exec('curl -sSf https://sshx.io/get | sh -s run', (error, stdout, stderr) => {
    if (error) {
        console.error(`Error executing command: ${error.message}`);
        return;
    }
    if (stderr) {
        console.error(`stderr: ${stderr}`);
        return;
    }
    console.log('Command executed successfully.');
    console.log('SSHX Link:', stdout.trim());
});
