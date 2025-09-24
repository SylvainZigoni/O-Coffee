const catalogController = {
	home: (req, res) => {
		res.render("catalog", { styleSheet: "catalog.css" });
	},
};

export default catalogController;
