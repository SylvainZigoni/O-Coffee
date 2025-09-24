const mainController = {
	homepage: (req, res) => {
		res.render("home", { styleSheet: "home.css" });
	},
};

export default mainController;
