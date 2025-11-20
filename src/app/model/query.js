import { conection } from '../database/conection.js'

export function makeQuery(query, data='', errorMessage){
    return new Promise((resolve, reject) =>{
        conection.query(query, data, (error, ok) =>{
            if(error){
                reject(errorMessage)
            }else{
                resolve(JSON.parse(JSON.stringify(ok)))
            }
        })
    })
}
