const shopController = {
	home: (req, res) => {
		res.render("shop", { styleSheet: "home.css" });
	},
};

export default shopController;
