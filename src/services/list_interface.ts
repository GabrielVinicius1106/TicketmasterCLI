import { read_number } from "../lib/io.js";
import { theme } from "../lib/theme.js";
import { Apresentacoes } from "../repositories/apresentacoes.js";
import { Artistas } from "../repositories/artistas.js";
import { Clientes } from "../repositories/clientes.js";
import { Eventos } from "../repositories/eventos.js";
import { Ingressos } from "../repositories/ingressos.js";
import { Organizadores } from "../repositories/organizadores.js";
import { Pedidos } from "../repositories/pedidos.js";

export async function select_interface(){

    while(true){
        console.clear();
        console.log(" --- Listar Registros ---");
        console.log()
        console.log(theme.output_bold(" 1 - CLIENTES"))
        console.log(theme.output_bold(" 2 - ARTISTAS"))
        console.log(theme.output_bold(" 3 - ORGANIZADORES"))
        console.log(theme.output_bold(" 4 - EVENTOS"))
        console.log(theme.output_bold(" 5 - INGRESSOS"))
        console.log(theme.output_bold(" 6 - PEDIDOS"))
        console.log(theme.output_bold(" 7 - APRESENTAÇÕES"))
        console.log();
        console.log(theme.error(" 0 - RETORNAR"));
        console.log();
    
        console.log();
        console.log(" ----------------------------------- ");
        console.log();
        
        const n: number = await read_number("Insira uma opção >>")
    
        switch(n){
    
            case 1:
                await Clientes.listAll()
                break;

            case 2:
                await Artistas.listAll()
                break;

            case 3:
                await Organizadores.listAll()
                break;

            case 4:
                await Eventos.listAll()
                break;

            case 5:
                await Ingressos.listAll()
                break;

            case 6:
                await Pedidos.listAll()
                break;

            case 7:
                await Apresentacoes.listAll()
                break;
            
            case 0:
                return;
        }

    }

}