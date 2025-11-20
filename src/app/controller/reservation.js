import reservation from "../model/reservation.js"

export class Reservation{
    async createReservation(req, res){
        const reservationData = req.body
        
        try {
            const reservationResult = await reservation.createReservation(reservationData)
            if(reservationResult.info){
                res.status(401).json(reservationResult)
            }else if(reservationResult.error){
                res.status(400).json(reservationResult)
            }else{
                res.status(201).json(reservationResult)
            }
        } catch (error) {
            res.status(500).json({error: error})
        }
    }
}