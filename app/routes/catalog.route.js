import { Router } from "express";
import catalogController from "../controllers/catalog.controller.js";

const catalogRouter = Router();

catalogRouter.get("/catalogue", catalogController.home);
catalogRouter.get("/catalogue/:id", catalogController.detail);

export default catalogRouter;
