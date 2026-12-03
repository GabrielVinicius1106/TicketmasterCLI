import { sql } from "./db.js";

export async function get_data_evento(codigo_evento: number){

    interface DataEvento {
        data_evento: Date
    }

    const res: DataEvento[] = await sql`SELECT data_evento FROM eventos WHERE codigo_evento = ${codigo_evento};`;

    if(!res[0]) return null

    const { data_evento } = res[0]

    const de = new Date(data_evento)

    return de
}