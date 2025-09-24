import { Router } from "express";
import mainRouter from "./main.route.js";
import catalogRouter from "./catalog.route.js";

const router = Router();

router.use(mainRouter);
router.use(catalogRouter);

export default router;
