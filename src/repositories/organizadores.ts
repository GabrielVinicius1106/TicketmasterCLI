import { templateLiteral } from "zod";
import { sql } from "../lib/db.js";
import { read_int, read_string } from "../lib/io.js";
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

        console.log(`${theme.output_bold('Cód.'.padEnd(4))} | ${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('CNPJ'.padEnd(16))} | ${theme.output_bold('Telefone'.padEnd(16))}`);

        for(const item of res){
        
            const { codigo_organizador, nome, cnpj, telefone } =  item

            console.log(`${codigo_organizador.toString().padEnd(4)} | ${nome.padEnd(32)} | ${cnpj.padEnd(16)} | ${telefone.padEnd(16)}`);
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

    public static async insert(){
        
                console.log();
        
                console.log(theme.output_bold(" ----------------------------------- "));
        
                console.log();
        
                const nome     : string = await read_string(" Insira o Nome do Organizador: ")
                const cnpj     : string = await read_string(" Insira o CNPJ do Organizador: ")
                const telefone : string = await read_string(" Insira o Telefone do Organizador: ")
    
                console.log();
    
                
                try {
                    
                    await sql`INSERT INTO organizadores (nome, cnpj, telefone) VALUES (${nome}, ${cnpj}, ${telefone});`
    
                    console.log(theme.success(" Organizador registrado com sucesso!"));
                
                } catch(e: any) {
    
                    console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));
        
                }
        
                console.log();
        
                const n: number = await read_int(theme.input_bold(" Pressione ENTER para CONTINUAR"))
        
                
            }

}