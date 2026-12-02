import { sql } from "../lib/db.js";
import { read_int } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Pedido {
    codigo_pedido   : number
    data_abertura   : Date
    data_fechamento : Date   | null
    codigo_cliente  : string
}


export class Pedidos {

    constructor(){}

    public static async listAll(){

        console.clear();
        
        console.log(theme.success(' -----------'));
        console.log(theme.success(" | Pedidos |"));
        console.log(theme.success(' -----------'));

        console.log();
        
        const res: Pedido[] = await sql`SELECT * FROM pedidos;`

        console.log(`${theme.output_bold('Cód. Pedido'.padEnd(12))} | ${theme.output_bold('Cód. Cliente'.padEnd(12))} | ${theme.output_bold('Data de Abertura'.padEnd(16))} | ${theme.output_bold('Data de Fechamento'.padEnd(16))}`);

        for(const item of res){
        
            const { codigo_cliente, codigo_pedido, data_abertura, data_fechamento } =  item

            const a = data_fechamento ? data_fechamento.toLocaleDateString('PT-BR') : '---'

            console.log(`${codigo_pedido.toString().padEnd(12)} | ${codigo_cliente.toString().padEnd(12)} | ${data_abertura.toLocaleDateString('PT-BR').padEnd(16)} | ${a.padEnd(16)}`);
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

}