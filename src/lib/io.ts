import { checkbox, input, number, select } from "@inquirer/prompts"
import { theme } from "./theme.js"
import { sql } from "./db.js"
import type { Apresentacao } from "../repositories/apresentacoes.js"

export async function read_number(message: string | void){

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

// Selects - Seleção Única

export async function select_organizadores(message: string | void){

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


    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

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

export async function select_eventos(message: string | void){

    interface Evento {
        codigo_evento : number
        titulo        : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Evento[] = await sql`SELECT codigo_evento, titulo FROM eventos;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_evento, titulo } = item

        choices.push({ value: codigo_evento, name: titulo })
    }

    const l = await select({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l
}

export async function select_artistas(message: string | void){

    interface Artista {
        codigo_artista : number
        nome           : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Artista[] = await sql`SELECT codigo_artista, nome FROM artistas;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_artista, nome } = item

        choices.push({ value: codigo_artista, name: nome })
    }

    const l = await select({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l
}

export async function select_pedidos(message: string | void){

    interface Evento {
        codigo_pedido : number
        nome          : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Evento[] = await sql`SELECT p.codigo_pedido, c.nome FROM pedidos p
                                    JOIN clientes c ON (p.codigo_cliente = c.codigo_cliente)
                                    WHERE p.data_fechamento IS NULL;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_pedido, nome } = item

        choices.push({ value: codigo_pedido, name: nome })
    }

    choices.push({ value: 0, name: "Nenhum" })

    const l = await select({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l
}

export async function select_clientes(message: string | void){

    interface Cliente {
        codigo_cliente : number
        nome           : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Cliente[] = await sql`SELECT codigo_cliente, nome FROM clientes;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_cliente, nome } = item

        choices.push({ value: codigo_cliente, name: nome })
    }

    choices.push({ value: 0, name: "Nenhum" })

    const l = await select({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l
}

export async function select_apresentacoes(message: string | void){

    interface Response {
        codigo_artista       : number
        codigo_evento        : number
        data_apresentacao    : Date
        horario_apresentacao : Date
        titulo               : string
        nome                 : string
    }

   
    interface Choice {
        value: Apresentacao
        name : string
    }

    const res: Response[] = await sql`SELECT ap.codigo_artista, ap.codigo_evento, ap.data_apresentacao, ap.horario_apresentacao, ev.titulo, ar.nome FROM apresentacoes ap
                                          JOIN artistas ar ON (ap.codigo_artista = ar.codigo_artista)
                                          JOIN eventos  ev ON (ev.codigo_evento = ap.codigo_evento);`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao, titulo, nome } = item

        choices.push({ value: {  codigo_artista, codigo_evento, data_apresentacao, horario_apresentacao}, name: `${titulo} ${nome} ${data_apresentacao.toLocaleDateString('PT-BR')} ${horario_apresentacao}`})
    }

    const l = await select({    
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

// Checkboxes - Mutiseleção

export async function checkbox_clientes(message: string | void){

    interface Cliente {
        codigo_cliente : number
        nome           : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Cliente[] = await sql`SELECT codigo_cliente, nome FROM clientes;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_cliente, nome } = item

        choices.push({ value: codigo_cliente, name: nome })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

export async function checkbox_ingressos(message: string | void){

    interface Ingresso {
        codigo_ingresso : number
        titulo          : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Ingresso[] = await sql`SELECT i.codigo_ingresso, e.titulo FROM ingressos i 
                                     JOIN eventos e ON (i.codigo_evento = e.codigo_evento) 
                                     ORDER BY e.titulo;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_ingresso, titulo } = item

        choices.push({ value: codigo_ingresso, name: titulo })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

export async function checkbox_eventos(message: string | void){

    interface Evento {
        codigo_evento : number
        titulo        : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Evento[] = await sql`SELECT codigo_evento, titulo FROM eventos;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_evento, titulo } = item

        choices.push({ value: codigo_evento, name: titulo })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

export async function checkbox_pedidos(message: string | void){

    interface Pedido {
        codigo_pedido : number
        nome          : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Pedido[] = await sql`SELECT p.codigo_pedido, c.nome FROM pedidos p
                                    JOIN clientes c ON (c.codigo_cliente = p.codigo_cliente)
                                    ORDER BY c.nome;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_pedido, nome } = item

        choices.push({ value: codigo_pedido, name: `${codigo_pedido} - ${nome}` })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

export async function checkbox_organizadores(message: string | void){

    interface Organizador {
        codigo_organizador : number
        nome               : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Organizador[] = await sql`SELECT codigo_organizador, nome FROM organizadores;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_organizador, nome } = item

        choices.push({ value: codigo_organizador, name: nome })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}

export async function checkbox_artistas(message: string | void){

    interface Artista {
        codigo_artista : number
        nome           : string
    }

    interface Choice {
        value: number
        name : string
    }

    const res: Artista[] = await sql`SELECT codigo_artista, nome FROM artistas;`;

    let choices: Choice[] = []

    if(res.length == 0){
        console.log(theme.error(" Não há registros!"));
        return null
    }

    for(const item of res){

        const { codigo_artista, nome } = item

        choices.push({ value: codigo_artista, name: nome })
    }

    const l = await checkbox({
        message: message ? theme.input(message) : '',
        choices: choices
    })

    return l

}
