import { sql } from "../lib/db.js";
import { read_int, read_string } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Cliente {
    codigo_cliente  : number
    nome            : string
    email           : string
    senha           : string
    data_nascimento : Date    

}

export class Clientes {

    constructor(){}

    public static async listAll(){

        console.clear();

        console.log(theme.success(' ------------'));
        console.log(theme.success(" | Clientes |"));
        console.log(theme.success(' ------------'));

        console.log();
        
        const res: Cliente[] = await sql`SELECT * FROM clientes;`

        console.log(`${theme.output_bold('Cód.'.padEnd(4))} | ${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('Email'.padEnd(32))} | ${theme.output_bold('Senha'.padEnd(16))} | ${theme.output_bold('Data de Nascimento'.padEnd(20))}`);

        for(const item of res){
        
            const { codigo_cliente, nome, email, senha, data_nascimento } =  item

            console.log(`${codigo_cliente.toString().padEnd(4)} | ${nome.padEnd(32)} | ${email.padEnd(32)} | ${senha.padEnd(16)} | ${data_nascimento.toLocaleDateString('PT-BR')}`);
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

    public static async insert(){

        console.log();

        console.log(theme.output_bold(" ----------------------------------- "));

        console.log();

        const nome : string = await read_string(" Insira o Nome do Cliente: ")
        const email: string = await read_string(" Insira o Email do Cliente: ")
        const senha: string = await read_string(" Insira a Senha do Cliente: ")
        const data_nascimento: string = await read_string("Insira a Data de Nascimento (dd/mm/yyyy): ")
        
        console.log();
        
        try {

                const dn = new Date(data_nascimento)
                
                if(dn > new Date()) throw new Error("Data de Nascimento Inválida!")
            
                await sql`INSERT INTO clientes (nome, email, senha, data_nascimento) VALUES (${nome}, ${email}, ${senha}, ${dn});`

                console.log(theme.success(" Cliente registrado com sucesso!"));
            
            } catch(e: any) {

                console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));

            }
    
            console.log();
    
            const n: number = await read_int(theme.input_bold(" Pressione ENTER para CONTINUAR"))

        
    }

}