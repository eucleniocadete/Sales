import { Router } from "express";
import { Reservation } from "../controller/reservation.js";

const reservation = new Reservation()

export const router = Router()

router.post("/reservation/create", reservation.createReservation)
