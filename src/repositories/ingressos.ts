import { sql } from "../lib/db.js";
import { read_int } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Ingresso {
    codigo_ingresso    : number
    preco              : number
    numero_assento     : number | null
    setor              : string
    data_compra        : Date   | null
    codigo_pedido      : number | null
    codigo_evento      : number
}

const brlFormatter = new Intl.NumberFormat("PT-BR", { style: 'currency', currency: "BRL" })

export class Ingressos {

    constructor(){}

    public static async listAll(){

        console.clear();

        console.log(theme.success(' -------------'));
        console.log(theme.success(" | Ingressos |"));
        console.log(theme.success(' -------------'));

        console.log();
        
        const res: Ingresso[] = await sql`SELECT * FROM ingressos ORDER BY codigo_pedido DESC;`

        for(const item of res){
        
            const { codigo_ingresso, preco, numero_assento, setor, data_compra, codigo_pedido, codigo_evento } =  item

            if(!codigo_pedido){
                console.log(theme.success(" DISPONÍVEL"));    
            } else {
                console.log(theme.error(" INDISPONÍVEL"));
            }

            console.log();

            console.log(`Cód. Ingresso : ${codigo_ingresso.toString().padEnd(4)}`);
            console.log(`Cód. Evento   : ${codigo_evento.toString().padEnd(4)}`);

            console.log();

            console.log(theme.output_bold(`Preço : ${theme.success(brlFormatter.format(preco))}`));
            
            console.log();
            
            console.log(theme.output_bold(`Setor : ${setor}`));
            console.log(theme.output_bold(`Nro. Assento : ${numero_assento ?? '---'}`));

            console.log();
            
            codigo_pedido && console.log(theme.output_bold(`Cód. Pedido: ${codigo_pedido}`)); 
            data_compra   && console.log(theme.output_bold(`Data da Compra: ${data_compra.toLocaleDateString('PT-BR')}`)); 

            console.log(theme.input_bold('----------------------------------------------------------------'));
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

}