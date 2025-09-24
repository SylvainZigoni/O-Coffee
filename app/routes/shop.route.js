import { Router } from "express";
import shopController from "../controllers/shop.controller.js";

const shopRouter = Router();

shopRouter.get("/boutique", shopController.home);

export default shopRouter;
