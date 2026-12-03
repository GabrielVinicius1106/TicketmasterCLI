import { sql } from "../lib/db.js";
import { select_clientes, read_number, checkbox_pedidos } from "../lib/io.js";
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

        if(res.length > 0){

            console.log(`${theme.output_bold('Cód. Pedido'.padEnd(12))} | ${theme.output_bold('Cód. Cliente'.padEnd(12))} | ${theme.output_bold('Data de Abertura'.padEnd(16))} | ${theme.output_bold('Data de Fechamento'.padEnd(16))}`);

            for(const item of res){
            
                const { codigo_cliente, codigo_pedido, data_abertura, data_fechamento } =  item

                const a = data_fechamento ? data_fechamento.toLocaleDateString('PT-BR') : '---'

                console.log(`${codigo_pedido.toString().padEnd(12)} | ${codigo_cliente.toString().padEnd(12)} | ${data_abertura.toLocaleDateString('PT-BR').padEnd(16)} | ${a.padEnd(16)}`);
            }
        } else {
            console.log(theme.error("Não há registros!"));
        }

        console.log();
        const a = await read_number(" Pressione ENTER para CONTINUAR")

        return
    }

    public static async insert(){
            
        console.log();

        console.log(theme.output_bold(" ----------------------------------- "));

        console.log();

        const codigo_cliente = await select_clientes(" Selecione o Cliente: ")

        console.log();
        
        try {   

            const now: Date = new Date()

            const day   = now.getDate()
            const month = now.getMonth()
            const year  = now.getFullYear()

            const hour  = now.getHours()
            const mins  = now.getMinutes()
            const secs  = now.getSeconds()

            const data_abertura: string = `${year}-${month}-${day} ${hour}:${mins}:${secs}` 
            
            await sql`INSERT INTO pedidos (codigo_cliente, data_abertura, data_fechamento) VALUES (${codigo_cliente}, ${data_abertura}, ${null});`

            console.log(theme.success(" Pedido registrado com sucesso!"));
            
        } catch(e: any) {

            console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));

            console.log();

            console.log(theme.error(` ${e.message}`));

        }
    
        console.log();

        const n: number = await read_number(theme.input_bold(" Pressione ENTER para CONTINUAR"))

                    
    }

    public static async delete(){
            
        console.log();

        console.log(theme.output_bold(" ----------------------------------- "));

        console.log();

        const codigos_pedido: number[] | null = await checkbox_pedidos(" Selecione o(s) Pedidos(s) que deseja EXCLUIR: ")

        console.log();

        if(codigos_pedido != null){

            if(codigos_pedido.length == 0){
    
                console.log(theme.output_bold(" Pedido(s) não selecionado(s)!"));
    
            } else {
        
                try {
                    
                    await sql.begin(async (tx) => {
    
                        // Disponibiliza os Ingressos Novamente
                        await tx`UPDATE ingressos SET data_compra = NULL, codigo_pedido = NULL WHERE codigo_pedido IN ${tx(codigos_pedido)};`
    
                        // Deleta o(s) Pedido(s)
                        await tx`DELETE FROM pedidos WHERE codigo_pedido IN ${tx(codigos_pedido)}`
                    })
    
                    const n = codigos_pedido.length
    
                    console.log(theme.success(` ${n} Pedido(s) deletado(s) com sucesso!`));
                    
                } catch(e: any) {
    
                    console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));
    
                    console.log(e.message);
    
                }
            }
        }

        console.log();

        const n: number = await read_number(theme.input_bold(" Pressione ENTER para CONTINUAR"))
    
    }



}