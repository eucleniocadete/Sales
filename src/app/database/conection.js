import mysql from 'mysql2'
import 'dotenv/config'

export const conection = mysql.createConnection({
    host: process.env.host,
    user: process.env.user,
    database: "db_sales",
    port: process.env.bd_port,
    password: process.env.pass
})
