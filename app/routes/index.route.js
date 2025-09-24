import { Router } from "express";
import mainRouter from "./main.route.js";

const router = Router();

router.use(mainRouter);

export default router;
