import { read_int } from "./src/lib/io.js";
import { theme } from "./src/lib/theme.js";
import { insert_interface } from "./src/services/insert_interface.js";
import { list_interface } from "./src/services/list_interface.js";

async function main(){

    while(true){

        console.clear()

        console.log(theme.output_bold(" --- Ticketmaster CLI ---"))
        console.log()
        console.log(theme.output_bold(" 1 - LISTAR REGISTROS"))
        console.log(theme.output_bold(" 2 - CRIAR REGISTROS"))
        console.log(theme.output_bold(" 3 - ATUALIZAR REGISTROS"))
        console.log(theme.output_bold(" 4 - DELETAR REGISTROS"))
        console.log();
        console.log(theme.success(" 5 - OPÇÕES EXTRAS"))
        console.log();
        console.log(theme.error(" 0 - SAIR"))

        console.log();
        console.log(" ----------------------------------- ");
        console.log();
        
        const n: number = await read_int("Insira uma opção >>")

        let a: number

        switch(n){


            case 0:
                console.clear()
                console.log()
                console.log(theme.output(" --- Aplicação Finalizada --- "))
                return 0

            case 1: 
                await list_interface()
                break;

            case 2: 
                await insert_interface()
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

            case 5:
                console.clear();
                console.log(" --- Opções Extras ---");
                console.log();
                a = await read_int(" Pressione ENTER para CONTINUAR")
                break;

            default: 
                continue
        }

    }

}

await main()