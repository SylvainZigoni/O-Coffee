import { Router } from "express";
import aboutController from "../controllers/about.controller.js";

const aboutRouter = Router();

aboutRouter.use("/about-us", aboutController.home);

export default aboutRouter;
