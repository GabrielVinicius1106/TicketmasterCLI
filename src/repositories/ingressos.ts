import { brlFormatter } from "../lib/brl_formatter.js";
import { sql } from "../lib/db.js";
import { select_eventos, select_pedidos, read_number, read_string, checkbox_ingressos } from "../lib/io.js";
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

export class Ingressos {

    constructor(){}

    public static async listAll(){

        console.clear();

        console.log(theme.success(' -------------'));
        console.log(theme.success(" | Ingressos |"));
        console.log(theme.success(' -------------'));

        console.log();
        
        const res: Ingresso[] = await sql`SELECT * FROM ingressos ORDER BY codigo_pedido DESC;`

        if(res.length > 0){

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

        const codigo_evento = await select_eventos(" Selecione o Evento: ")

        const preco          = await read_number(" Insira o Preço do Ingresso: ")
        const numero_assento = await read_number(" Insira o Número do Assento (se houver): ")

        const setor       = await read_string(" Insira o Setor para o Evento: ")
        const data_compra = await read_string(" Insira a Data de Compra (se houver): ")

        const codigo_pedido = await select_pedidos(" Selecione o Comprador ou Nenhum: ")

        console.log();
        
        try {   

            let dc: Date | null = new Date(data_compra)
            
            if(codigo_pedido == 0) dc = null
                                
            await sql`INSERT INTO ingressos (codigo_evento, preco, numero_assento, setor, data_compra, codigo_pedido) VALUES (${codigo_evento}, ${preco}, ${numero_assento == 0 ? null : numero_assento}, ${setor}, ${dc}, ${codigo_pedido == 0 ? null : codigo_pedido});`

            console.log(theme.success(" Ingresso registrado com sucesso!"));
            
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

        const codigos_ingresso: number[] | null = await checkbox_ingressos(" Selecione o(s) Ingresso(s) que deseja EXCLUIR: ")

        console.log();

        if(codigos_ingresso != null){

            if(codigos_ingresso.length == 0){
    
                console.log(theme.output_bold(" Ingresso(s) não selecionado(s)!"));
    
            } else {
        
                try {
                    
                    await sql.begin(async (tx) => {
                        await tx`DELETE FROM ingressos WHERE codigo_ingresso IN ${tx(codigos_ingresso)}`
                    })
    
                    const n = codigos_ingresso.length
    
                    console.log(theme.success(` ${n} Ingresso(s) deletado(s) com sucesso!`));
                    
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