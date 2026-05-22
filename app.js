const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
    res.send('<h1>CI/CD Pipeline Working Successfully!</h1><p>Managed via Kubernetes & Terraform.</p>');
});

app.listen(PORT, () => {
    console.log(`Server is running on port ${PORT}`);
});