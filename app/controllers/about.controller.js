const aboutController = {
	home: (req, res) => {
		res.render("about", { styleSheet: "home.css" });
	},
};

export default aboutController;
