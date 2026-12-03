import { number } from "zod";
import { sql } from "../lib/db.js";
import { select_clientes, read_number, read_string, checkbox_clientes } from "../lib/io.js";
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

        if(res.length > 0){

            
            console.log(`${theme.output_bold('Cód.'.padEnd(4))} | ${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('Email'.padEnd(32))} | ${theme.output_bold('Senha'.padEnd(16))} | ${theme.output_bold('Data de Nascimento'.padEnd(20))}`);
            
            for(const item of res){
            
                const { codigo_cliente, nome, email, senha, data_nascimento } =  item
                
                console.log(`${codigo_cliente.toString().padEnd(4)} | ${nome.padEnd(32)} | ${email.padEnd(32)} | ${senha.padEnd(16)} | ${data_nascimento.toLocaleDateString('PT-BR')}`);
            }
        
        } else {
            console.log(theme.error(" Não há registros!"));
        }

        console.log();
        const a = await read_number(" Pressione ENTER para CONTINUAR")

        return
    }

    public static async insert(){

        console.log();

        console.log(theme.output_bold(" ----------------------------------- "));

        console.log();

        const nome   = await read_string(" Insira o Nome do Cliente: ")
        const email  = await read_string(" Insira o Email do Cliente: ")
        const senha  = await read_string(" Insira a Senha do Cliente: ")
        const data_nascimento = await read_string("Insira a Data de Nascimento (dd/mm/yyyy): ")
        
        console.log();
        
        try {

            const dn = new Date(data_nascimento)
            
            if(dn > new Date()) throw new Error("Data de Nascimento Inválida!")
        
            await sql`INSERT INTO clientes (nome, email, senha, data_nascimento) VALUES (${nome}, ${email}, ${senha}, ${dn});`

            console.log(theme.success(" Cliente registrado com sucesso!"));
            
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

        const codigos_cliente: number[] | null = await checkbox_clientes(" Selecione o(s) Cliente(s) que deseja EXCLUIR: ")

        console.log();

        if(codigos_cliente != null){

            if(codigos_cliente.length == 0){
    
                console.log(theme.output_bold(" Cliente(s) não selecionado(s)!"));
    
            } else {
    
                try {
                    
                    // Inicializa uma Transação 
                    await sql.begin(async (tx) => {
                        
                        // Disponibiliza os Ingressos Novamente
                        await tx`UPDATE ingressos SET data_compra = NULL, codigo_pedido = NULL WHERE codigo_pedido IN (SELECT codigo_pedido FROM pedidos WHERE codigo_cliente IN ${tx(codigos_cliente)});`
            
                        // Deleta Todos os Pedidos Realizados pelo(s) Cliente(s)
                        await tx`DELETE FROM pedidos  WHERE codigo_cliente IN ${tx(codigos_cliente)};`
                        
                        // Deleta o(s) Cliente(s)
                        await tx`DELETE FROM clientes WHERE codigo_cliente IN ${tx(codigos_cliente)};`
        
                        // tx() : Transforma o Array [] de JS para uma Tupla de SQL ()
        
                    })
        
        
                    console.log(theme.success(" Cliente(s) deletado(s) com sucesso!"));
                    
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