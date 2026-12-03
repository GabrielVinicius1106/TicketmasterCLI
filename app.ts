import { read_number } from "./src/lib/io.js";
import { theme } from "./src/lib/theme.js";
import { delete_interface } from "./src/services/delete_interface.js";
import { extra_options } from "./src/services/extra_options.js";
import { insert_interface } from "./src/services/insert_interface.js";
import { select_interface } from "./src/services/list_interface.js";

async function main(){

    while(true){

        console.clear()

        console.log(theme.output_bold(" --- Ticketmaster CLI ---"))
        console.log()
        console.log(theme.output_bold(" 1 - LISTAR REGISTROS"))
        console.log(theme.output_bold(" 2 - CRIAR REGISTROS"))
        console.log(theme.output_bold(" 3 - DELETAR REGISTROS"))
        console.log();
        console.log(theme.success(" 4 - OPÇÕES EXTRAS"))
        console.log();
        console.log(theme.error(" 0 - SAIR"))

        console.log();
        console.log(" ----------------------------------- ");
        console.log();
        
        const n: number = await read_number("Insira uma opção >>")

        let a: number

        switch(n){


            case 0:
                console.clear()
                console.log()
                console.log(theme.output_bold(" ------------------------ "))
                console.log(theme.output_bold(" | APLICATIVO ENCERRADO | "))
                console.log(theme.output_bold(" ------------------------ "))
                return 0

            case 1: 
                await select_interface()
                break;

            case 2: 
                await insert_interface()
                break;

            case 3: 
                await delete_interface()
                break;

            case 4:
                await extra_options()
                break;

            default: 
                continue
        }

    }

}

await main()