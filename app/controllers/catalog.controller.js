import mainMapper from "../datamappers/main.datamapper.js";

const catalogController = {
	async home(req, res) {
		// try {
		const coffeeNumber = await mainMapper.countCoffee();
		const data = await mainMapper.getLastCoffees(
			coffeeNumber.coffee_number
		);
		res.render("catalog", { styleSheet: "catalog.css", coffees: data });
		// } catch (error) {
		// 	console.error(`Erreur lors de la récupération de données`, error);
		// 	res.status(500).send(`Erreur lors de la récupération`);
		// }
	},
	detail: (req, res) => {
		res.render("coffee-detail", { styleSheet: "catalog.css" });
	},
};

export default catalogController;
