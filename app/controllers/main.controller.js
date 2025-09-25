// import mainMapper from "../datamappers/main.datamapper.js";

// const mainController = {
// 	async homepage(req, res) {
// 		try {
// 		const coffeeNumber = await mainMapper.countCoffee;

// 		const data = await mainMapper.getLastCoffees;
// 		res.render("home", { styleSheet: "home.css" });
// 		} catch (error) {
// 			console.error(`Erreur lors de la récupération de données`, error);
// 			res.status(500).send(`Erreur lors de la récupération de données`);
// 		}
// 	},
// };

const mainController = {
	homepage(req, res) {
		// try {

		res.render("home", { styleSheet: "home.css" });
		// } catch (error) {
		// 	console.error(`Erreur lors de la récupération de données`, error);
		// 	res.status(500).send(`Erreur lors de la récupération de données`);
		// }
	},
};

export default mainController;
