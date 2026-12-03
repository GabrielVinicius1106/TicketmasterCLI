import { sql } from "../lib/db.js";
import { checkbox_artistas, read_number, read_string } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Artista {
    codigo_artista  : number
    nome            : string
    cpf             : string | null
    cnpj            : string | null
    data_nascimento : Date   | null
}

export class Artistas {

    constructor(){}

    public static async listAll(){

        console.clear();
        
        console.log(theme.success(' ------------'));
        console.log(theme.success(" | Artistas |"));
        console.log(theme.success(' ------------'));

        console.log();
        
        const res: Artista[] = await sql`SELECT * FROM artistas;`

        if(res.length > 0){

            
            console.log(`${theme.output_bold('Cód.'.padEnd(4))} | ${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('CPF'.padEnd(16))} | ${theme.output_bold('CNPJ'.padEnd(16))} | ${theme.output_bold('Data de Nascimento'.padEnd(20))}`);
            
            for(const item of res){
                
                const { codigo_artista, nome, cpf, cnpj, data_nascimento } =  item

                const a = cpf  ? cpf  : '---'
                const b = cnpj ? cnpj : '---'
                const c = data_nascimento ? data_nascimento.toLocaleDateString('PT-BR') : '---'
                
                console.log(`${codigo_artista.toString().padEnd(4)} | ${nome.padEnd(32)} | ${a.padEnd(16)} | ${b.padEnd(16)} | ${c}`);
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

        const nome = await read_string(" Insira o Nome do Artista: ")
        const cpf  = await read_string(" Insira o CPF do Artista (se houver): ")
        const cnpj = await read_string(" Insira o CNPJ do Artista (se houver): ")
        const data_nascimento = await read_string(" Insira a Data de Nascimento (dd/mm/yyyy): ")

        console.log();

        
        try {
            
            const dn = new Date(data_nascimento)
            
            if(dn > new Date()) throw new Error("Data de Nascimento Inválida!")
            
            await sql`INSERT INTO artistas (nome, cpf, cnpj, data_nascimento) VALUES (${nome}, ${cpf ? cpf : null}, ${cnpj ? cnpj : null}, ${dn});`

            console.log(theme.success(" Artista registrado com sucesso!"));
        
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

        const codigos_artista: number[] | null = await checkbox_artistas(" Selecione o(s) Artista(s) que deseja EXCLUIR: ")

        console.log();

        if(codigos_artista != null){

            if(codigos_artista.length == 0){
    
                console.log(theme.output_bold(" Artista(s) não selecionado(s)!"));
    
            } else {
    
                try {
                    
                    // Inicializa uma Transação
                    await sql.begin(async (tx) => {
                        
                        await tx`DELETE FROM apresentacoes WHERE codigo_artista IN ${tx(codigos_artista)}`
        
                        await tx`DELETE FROM artistas WHERE codigo_artista IN ${tx(codigos_artista)}`
                
                    })
        
                    const n = codigos_artista.length
        
                    console.log(theme.success(` ${n} Artista(s) deletado(s) com sucesso!`));
                    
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