import mainMapper from "../datamappers/main.datamapper.js";

const mainController = {
	async homepage(req, res) {
		try {
			const data = await mainMapper.getLastCoffees(3);
			res.render("home", { styleSheet: "home.css", coffees: data });
		} catch (error) {
			console.error(`Erreur lors de la récupération de données`, error);
			res.status(500).send(`Erreur lors de la récupération de données`);
		}
	},
};

export default mainController;
