import express from "express";
import "dotenv/config";
import router from "./app/routes/index.route.js";

const app = express();
const port = process.env.PORT || 3000;

app.set("view engine", "ejs");
app.set("views", "./app/views");
app.use(express.static("./app/public"));

app.use(router);

app.listen(port, () => {
	console.log(`Le serveur est lancé sur l'adresse http://localhost:${port}`);
});
