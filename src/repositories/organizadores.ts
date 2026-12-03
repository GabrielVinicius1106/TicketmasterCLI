import { templateLiteral } from "zod";
import { sql } from "../lib/db.js";
import { checkbox_organizadores, read_number, read_string } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Organizador {
    codigo_organizador  : number
    nome                : string
    cnpj                : string
    telefone            : string
}

export class Organizadores {

    constructor(){}

    public static async listAll(){

        console.clear();

        console.log(theme.success(' -----------------'));
        console.log(theme.success(" | Organizadores |"));
        console.log(theme.success(' -----------------'));

        console.log();
        
        const res: Organizador[] = await sql`SELECT * FROM organizadores;`

        if(res.length > 0){

            console.log(`${theme.output_bold('Cód.'.padEnd(4))} | ${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('CNPJ'.padEnd(16))} | ${theme.output_bold('Telefone'.padEnd(16))}`);

            for(const item of res){
            
                const { codigo_organizador, nome, cnpj, telefone } =  item

                console.log(`${codigo_organizador.toString().padEnd(4)} | ${nome.padEnd(32)} | ${cnpj.padEnd(16)} | ${telefone.padEnd(16)}`);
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

        const nome     = await read_string(" Insira o Nome do Organizador: ")
        const cnpj     = await read_string(" Insira o CNPJ do Organizador: ")
        const telefone = await read_string(" Insira o Telefone do Organizador: ")

        console.log();

        
        try {
            
            await sql`INSERT INTO organizadores (nome, cnpj, telefone) VALUES (${nome}, ${cnpj}, ${telefone});`

            console.log(theme.success(" Organizador registrado com sucesso!"));
        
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

        const codigos_organizador: number[] | null = await checkbox_organizadores(" Selecione o(s) Organizador(s) que deseja EXCLUIR: ")

        console.log();

        if(codigos_organizador != null){

            if(codigos_organizador.length == 0){
    
                console.log(theme.output_bold(" Organizador(s) não selecionado(s)!"));
    
            } else {
    
                try {
                    
                    // Inicializa uma Transação
                    await sql.begin(async (tx) => {
                        
                        // Deleta os Ingressos dos Eventos
                        await tx`DELETE FROM ingressos WHERE codigo_evento IN (SELECT codigo_evento FROM eventos WHERE codigo_organizador IN ${tx(codigos_organizador)});`
                        
                        // Deleta as Apresentações dos Eventos
                        await tx`DELETE FROM apresentacoes WHERE codigo_evento IN (SELECT codigo_evento FROM eventos WHERE codigo_organizador IN ${tx(codigos_organizador)});`

                        // Deleta Todos os Eventos criado(s) pelo(s) Organizador(s)
                        await tx`DELETE FROM eventos WHERE codigo_organizador IN ${tx(codigos_organizador)};`
                        
                        // Deleta o(s) Organizadores(s)
                        await tx`DELETE FROM organizadores WHERE codigo_organizador IN ${tx(codigos_organizador)};`
                
                    })
        
                    const n = codigos_organizador.length
        
                    console.log(theme.success(` ${n} Organizadores(s) deletado(s) com sucesso!`));
                    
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