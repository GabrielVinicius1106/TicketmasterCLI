import { read } from "node:fs";
import { read_int } from "./src/io.js";
import { theme } from "./src/theme.js";

async function main(){

    while(true){

        console.clear()

        console.log(theme.output_bold(" --- Ticketmaster CLI ---"))
        console.log()
        console.log(theme.output_bold(" 1 - LISTAR     REGISTROS"))
        console.log(theme.output_bold(" 2 - CRIAR      REGISTROS"))
        console.log(theme.output_bold(" 3 - ATUALIZAR  REGISTROS"))
        console.log(theme.output_bold(" 4 - DELETAR    REGISTROS"))
        console.log();
        console.log(theme.output_bold(" 0 - SAIR"))

        console.log();
        
        const n: number = await read_int("Insira uma opção >>")

        let a: number

        switch(n){


            case 0:
                console.clear()
                console.log()
                console.log(theme.output(" --- Aplicação Finalizada --- "))
                return

            case 1: 
                console.clear();
                console.log(" --- Listar Registros ---");
                console.log()
                a = await read_int(" Pressione ENTER para CONTINUAR")
                break;

            case 2: 
                console.clear();
                console.log(" --- Criar Registros ---");
                console.log();
                a = await read_int(" Pressione ENTER para CONTINUAR")
                break;

            case 3: 
                console.clear();
                console.log(" --- Atualizar Registros ---");
                console.log();
                a = await read_int(" Pressione ENTER para CONTINUAR")
                break;

            case 4: 
                console.clear();
                console.log(" --- Excluir Registros ---");
                console.log();
                a = await read_int(" Pressione ENTER para CONTINUAR")
                break;
                

            default: 
                continue
        }

    }

}

await main()