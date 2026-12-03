import { sql } from "../lib/db.js";
import { select_organizadores, read_number, read_string, checkbox_eventos } from "../lib/io.js";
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

        if(res.length > 0){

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

        const codigo_organizador = await select_organizadores(" Selecione o Organizador: ")

        const titulo    = await read_string(" Insira o Título do Evento: ")
        const descricao = await read_string(" Insira a Descrição do Evento: ")

        const data_evento    = await read_string(" Insira a Data do Evento (dd/mm/yyyy): ")
        const horario_evento = await read_string(" Insira o Horário do Evento (hh:mm): ")


        const classificacao = await read_number(" Insira a Classificação do Evento (0 - 18): ")

        console.log();

        console.log(theme.output_bold(" --- Endereço do Evento ---"));

        console.log();

        const pais   = await read_string(theme.input_bold(" Insira o País do Evento: "))
        const cidade = await read_string(theme.input_bold(" Insira a Cidade do Evento: "))

        const rua    = await read_string(theme.input_bold(" Insira a Rua: "))
        const numero = await read_number(theme.input_bold(" Insira o Número: "))                  

        console.log();
        
        try {

            if(classificacao < 0 || classificacao > 18) throw new Error("Classificação Inválida!")

            const de = new Date(data_evento) 
            
            if(de < new Date()) throw new Error("Data do Evento Inválida!")
        
            await sql`INSERT INTO eventos (titulo, descricao, data_evento, horario_evento, classificacao, pais, cidade, rua, numero, codigo_organizador) VALUES (${titulo}, ${descricao}, ${de}, ${horario_evento}, ${classificacao}, ${pais}, ${cidade}, ${rua}, ${numero}, ${codigo_organizador});`

            console.log(theme.success(" Evento registrado com sucesso!"));
        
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
    
            const codigos_evento: number[] | null = await checkbox_eventos(" Selecione o(s) Evento(s) que deseja EXCLUIR: ")
    
            console.log();

            if(codigos_evento != null){

                if(codigos_evento.length == 0){
        
                    console.log(theme.output_bold(" Evento(s) não selecionado(s)!"));
        
                } else {
            
                    try {
                        
                        await sql.begin(async (tx) => {
    
                            await tx`DELETE FROM apresentacoes WHERE codigo_evento IN ${tx(codigos_evento)}`
    
                            await tx`DELETE FROM ingressos WHERE codigo_evento IN ${tx(codigos_evento)}`
    
                            await tx`DELETE FROM eventos WHERE codigo_evento IN ${tx(codigos_evento)}`
                        })
        
                        const n = codigos_evento.length
        
                        console.log(theme.success(` ${n} Eventos(s) deletado(s) com sucesso!`));
                        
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