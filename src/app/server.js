import { app } from "./app.js";
import 'dotenv/config'
import { conection } from './database/conection.js';

const port = process.env.PORT

app.listen(port, () =>{
    conection.connect(error =>{
        if(error){
            console.log("Falha na conexão :(")
        }else{
            console.log("Conexão realizada com sucesso :)")
        }
    })
})
