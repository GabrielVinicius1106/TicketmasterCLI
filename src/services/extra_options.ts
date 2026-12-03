import { read_number } from "../lib/io.js";
import { theme } from "../lib/theme.js";
import { list_all_customers_and_their_orders, list_artists_and_their_events, list_events_their_tickets_and_total_value, list_orders_still_in_the_cart } from "./extra_queries.js";

export async function extra_options() {

    while(true){

        console.clear();
        console.log(" --- Opções Extras ---");
        console.log()
        console.log(theme.output_bold(" 1 - LISTAR ARTISTAS e EVENTOS ONDE IRÃO SE APRESENTAR"))
        console.log(theme.output_bold(" 2 - SELECIONAR os PEDIDOS DE CLIENTES que ainda estão no CARRINHO"))
        console.log(theme.output_bold(" 3 - LISTAR TODOS OS CLIENTES, seus PEDIDOS e o VALOR TOTAL DE CADA PEDIDO"))
        console.log(theme.output_bold(" 4 - LISTAR TODOS os EVENTOS, a QUANTIDADE DE INGRESSOS VENDIDOS, o TOTAL FATURADO e o VALOR DE CADA INGRESSO"))
        console.log();
        console.log(theme.error(" 0 - RETORNAR"));
        console.log();
    
        console.log();
        console.log(" ----------------------------------- ");
        console.log();
        
        const n: number = await read_number("Insira uma opção >>")
    
        switch(n){
    
            case 1:
                await list_artists_and_their_events()
                break;
    
            case 2:
                await list_orders_still_in_the_cart()
                break;
    
            case 3:
                await list_all_customers_and_their_orders()
                break;
    
            case 4:
                await list_events_their_tickets_and_total_value()
                break;
            
            case 0:
                return;
        }
    }

}