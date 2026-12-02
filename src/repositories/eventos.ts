import { sql } from "../lib/db.js";
import { list_organizadores, read_int, read_string } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export interface Evento {
    codigo_evento      : number
    titulo             : string
    descricao          : string
    data_evento        : Date
    horario_evento     : Date
    classificacao      : number
    pais               : string
    cidade             : string
    rua                : string
    numero             : number
    codigo_organizador : number
}

export class Eventos {

    constructor(){}

    public static async listAll(){

        console.clear();

        console.log(theme.success(' -----------'));
        console.log(theme.success(" | Eventos |"));
        console.log(theme.success(' -----------'));

        console.log();
        
        const res: Evento[] = await sql`SELECT * FROM eventos;`

        for(const item of res){
        
            const { codigo_evento, codigo_organizador, titulo, descricao, classificacao, pais, cidade, rua, numero, data_evento, horario_evento } =  item

            console.log(`Cód. Evento : ${codigo_evento.toString().padEnd(4)}`);
            console.log(`Cód. Organizador : ${codigo_organizador.toString().padEnd(4)}`);

            console.log();

            console.log(theme.success(`Título : ${titulo.padEnd(32)}`));
            console.log(theme.output_bold(`Descrição : ${descricao.padEnd(128)}`));
            console.log(theme.output_bold(`Classificação : ${classificacao} Anos`));

            
            console.log();

            console.log(theme.output_bold(`País   : ${pais}`));
            console.log(theme.output_bold(`Cidade : ${cidade}`));
            console.log(theme.output_bold(`Rua    : ${rua.trimEnd()}, ${numero}`));
            console.log(theme.output_bold(`Data/Horário: ${data_evento.toLocaleDateString('PT-BR')} ${horario_evento}`));

            console.log(theme.input_bold('----------------------------------------------------------------'));
        }

        console.log();
        const a = await read_int(" Pressione ENTER para CONTINUAR")

        return
    }

    public static async insert(){
    
            console.log();
    
            console.log(theme.output_bold(" ----------------------------------- "));
    
            console.log();

            const codigo_organizador = await list_organizadores(" Selecione o Organizador: ")
    
            const titulo   : string = await read_string(" Insira o Título do Evento: ")
            const descricao: string = await read_string(" Insira a Descrição do Evento: ")
    
            const data_evento   : string = await read_string(" Insira a Data do Evento (dd/mm/yyyy): ")
            const horario_evento: string = await read_string(" Insira o Horário do Evento (hh:mm): ")

            const classificacao: number = await read_int(" Insira a Classificação do Evento (0 - 18): ")

            console.log();

            console.log(theme.output_bold(" --- Endereço do Evento ---"));

            console.log();

            const pais  : string = await read_string(theme.input_bold(" Insira o País do Evento: "))
            const cidade: string = await read_string(theme.input_bold(" Insira a Cidade do Evento: "))

            const rua   : string = await read_string(theme.input_bold(" Insira a Rua: "))
            const numero: number = await read_int(theme.input_bold(" Insira o Número: "))                  

            console.log();
            
            try {
    
                    const de = new Date(data_evento) 
                    
                    if(de < new Date()) throw new Error("Data do Evento Inválida!")
                
                    await sql`INSERT INTO eventos (titulo, descricao, data_evento, horario_evento, classificacao, pais, cidade, rua, numero, codigo_organizador) VALUES (${titulo}, ${descricao}, ${de}, ${horario_evento}, ${classificacao}, ${pais}, ${cidade}, ${rua}, ${numero}, ${codigo_organizador});`
    
                    console.log(theme.success(" Evento registrado com sucesso!"));
                
                } catch(e: any) {
    
                    console.log(theme.error(" Algo de errado ocorreu! Tente novamente! "));
    
                }
        
                console.log();
        
                const n: number = await read_int(theme.input_bold(" Pressione ENTER para CONTINUAR"))
    
            
        }

}