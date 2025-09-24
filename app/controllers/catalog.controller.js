const catalogController = {
	home: (req, res) => {
		res.render("catalog", { styleSheet: "catalog.css" });
	},
	detail: (req, res) => {
		res.render("coffee-detail.ejs", { styleSheet: "catalog.css" });
	},
};

export default catalogController;
