import { sql } from "../lib/db.js";
import { read_int } from "../lib/io.js";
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

        console.log(`${theme.output_bold('Cód. Artista'.padEnd(12))} | ${theme.output_bold('Cód. Evento'.padEnd(12))} | ${theme.output_bold('Data de Apresentação'.padEnd(20))} | ${theme.output_bold('Horário de Apresentação'.padEnd(24))}`);

        for(const item of res){
        
            const { codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao } =  item

            console.log(`${codigo_artista.toString().padEnd(12)} | ${codigo_evento.toString().padEnd(12)} | ${data_apresentacao.toLocaleDateString('PT-BR').padEnd(20)} | ${horario_apresentacao.toString().padEnd(24)}`);
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

}