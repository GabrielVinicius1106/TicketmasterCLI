import { input, number, select } from "@inquirer/prompts"
import { theme } from "./theme.js"
import { ChildProcess } from "node:child_process"
import { sql } from "./db.js"

export async function read_int(message: string | void){

    const n = await number({
        message: message ? theme.input(message) : '',
        default: 0
    })

    if(!n) return 0

    return n
}

export async function read_string(message: string | void){

    const s = await input({
        message: message ? theme.input(message) : '',
        default: undefined
    })

    return s
}

export async function list_organizadores(message: string | void){

    interface Organizador {
        codigo_organizador: number
        nome              : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Organizador[] = await sql`SELECT codigo_organizador, nome FROM organizadores;`;

    let choices: Choice[] = []

    for(const item of res){

        const { codigo_organizador, nome } = item

        choices.push({ value: codigo_organizador, name: nome })
    }

    const l = await select({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l
}
