import { Router } from "express";
import mainRouter from "./main.route.js";
import catalogRouter from "./catalog.route.js";
import aboutRouter from "./about.route.js";
import shopRouter from "./shop.route.js";

const router = Router();

router.use(mainRouter);
router.use(catalogRouter);
router.use(aboutRouter);
router.use(shopRouter);

export default router;
