import { sql } from "../lib/db.js";
import { select_artistas, select_eventos, read_number, read_string, select_apresentacoes } from "../lib/io.js";
import { get_data_evento } from "../lib/functions.js";
import { theme } from "../lib/theme.js";

export interface Apresentacao {
    codigo_artista       : number
    codigo_evento        : number
    data_apresentacao    : Date
    horario_apresentacao : Date
}


export class Apresentacoes {

    constructor(){}

    public static async listAll(){

        console.clear();
        
        console.log(theme.success(' -----------------'));
        console.log(theme.success(" | Apresentações |"));
        console.log(theme.success(' -----------------'));

        console.log();
        
        const res: Apresentacao[] = await sql`SELECT * FROM apresentacoes;`

        if(res.length > 0){

            
            console.log(`${theme.output_bold('Cód. Artista'.padEnd(12))} | ${theme.output_bold('Cód. Evento'.padEnd(12))} | ${theme.output_bold('Data de Apresentação'.padEnd(20))} | ${theme.output_bold('Horário de Apresentação'.padEnd(24))}`);
            
            for(const item of res){
                
                const { codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao } =  item
                
                console.log(`${codigo_artista.toString().padEnd(12)} | ${codigo_evento.toString().padEnd(12)} | ${data_apresentacao.toLocaleDateString('PT-BR').padEnd(20)} | ${horario_apresentacao.toString().padEnd(24)}`);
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

        const codigo_evento  = await select_eventos(" Selecione o Evento: ")

        if(codigo_evento == null){
            console.log("Não há Eventos cadastrados!");
            return
        }

        const codigo_artista       = await select_artistas(" Selecione o Artista: ")

        const horario_apresentacao = await read_string(" Insira o Horário de Apresentação (hh:mm): ")

        const data_apresentacao    = await get_data_evento(codigo_evento)

        console.log();
        
        try {   
            
            await sql`INSERT INTO apresentacoes (codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao) VALUES (${codigo_artista}, ${codigo_evento}, ${data_apresentacao}, ${horario_apresentacao});`

            console.log(theme.success(" Apresentação registrada com sucesso!"));
            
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

        const apresentacao: Apresentacao | null = await select_apresentacoes(" Selecione a Apresentação que deseja EXCLUIR: ")

        console.log();

        if(apresentacao != null){
            
            try {
    
                const { codigo_artista, codigo_evento, horario_apresentacao, data_apresentacao } = apresentacao
                
                await sql`DELETE FROM apresentacoes WHERE codigo_artista = ${codigo_artista} AND codigo_evento = ${codigo_evento} AND data_apresentacao = ${data_apresentacao} AND horario_apresentacao = ${horario_apresentacao};`
    
                console.log(theme.success(" Apresentação deletada com sucesso!"));
                
            } catch(e: any) {
    
                console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));
    
                console.log(e.message);
    
            }

        }

        console.log();

        const n: number = await read_number(theme.input_bold(" Pressione ENTER para CONTINUAR"))
    
    }

}