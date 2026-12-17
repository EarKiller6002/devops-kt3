const app = require('./app');

const PORT = process.envPORT || 3000;

app.listen(PORT, () => {
	console.log(`Server is running on port ${PORT}`);
});
