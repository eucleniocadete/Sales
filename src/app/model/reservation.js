import { makeQuery } from "./query.js"

class Reservation{
    async createReservation(data){
        const query = [
            "INSERT INTO reservations (name, email, seats_id, package, price, payment_url) VALUES (?,?,?,?,?,?)",
            "UPDATE seats SET status=? WHERE id=?",
            "SELECT seats.status FROM seats JOIN reservations ON seats.id=?"
        ]

        try {
            const status = await makeQuery(query[2], data.seats_id, "Ocorreu um erro inesperado")
            if(status[0].status == "available"){
                
                try {
                    await makeQuery(
                    query[0],
                        [data.name, data.email, data.seats_id, data.package, data.price, data.payment_url],
                        "Não foi possível fazer a reserva"
                    )
                    
                    try {
                        await makeQuery(query[1], ["unvailable", data.seats_id], "Ocorreu um erro inesperado")
                        
                        return {message: "Reserva feita com sucesso"}
    
                    } catch (error) {
                        return {error: error}
                    }
                } catch (error) {
                    return {error: error}
                }

            }

            return {info: "Acento ocupado"}

        } catch (error) {
            return {error: error}
        }
    }
}

export default new Reservation()
