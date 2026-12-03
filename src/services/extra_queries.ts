import { brlFormatter } from "../lib/brl_formatter.js";
import { sql } from "../lib/db.js";
import { read_number } from "../lib/io.js";
import { theme } from "../lib/theme.js";

export async function list_artists_and_their_events(){

    interface Row {
        nome                : string
        titulo              : string
        data_apresentacao   : Date
        horario_apresentacao: Date
    }

    const res: Row[] = await sql`SELECT ar.nome, e.titulo, ap.data_apresentacao, ap.horario_apresentacao  FROM artistas ar
                                 JOIN apresentacoes ap ON (ar.codigo_artista = ap.codigo_artista)
                                 JOIN eventos e        ON (ap.codigo_evento  = e.codigo_evento)
                                 ORDER BY ap.data_apresentacao ASC, ap.horario_apresentacao ASC;`

    
    console.clear();
        
    console.log(theme.success(' ----------------------'));
    console.log(theme.success(" | Artistas & Eventos |"));
    console.log(theme.success(' ----------------------'));

    console.log();

    if(res.length > 0){

        console.log(`${theme.output_bold('Artista'.padEnd(32))} | ${theme.output_bold('Data de Apresentação'.padEnd(20))} | ${theme.output_bold('Horário de Apresentação'.padEnd(24))} | ${theme.output_bold('Evento'.padEnd(32))}`);
            
        for(const item of res){
            
            const { nome, data_apresentacao, horario_apresentacao, titulo } =  item
            
            console.log(`${nome.padEnd(32)} | ${data_apresentacao.toLocaleDateString('PT-BR').padEnd(20)} | ${horario_apresentacao.toString().padEnd(24)} | ${titulo.padEnd(32)}`);
        }

    } else {
        console.log(theme.error(" Não há registros!"));
    }

    console.log();
    const a = await read_number(" Pressione ENTER para CONTINUAR")

    return
}

export async function list_orders_still_in_the_cart(){

    interface Row {
        nome                : string
        codigo_pedido       : string
        data_abertura       : Date
        total               : number
        qntd_ingressos      : number
    }

    const res: Row[] = await sql`SELECT c.nome, p.codigo_pedido, p.data_abertura, SUM(i.preco) AS total, COUNT(i.codigo_ingresso) AS qntd_ingressos FROM clientes c
                                 JOIN pedidos   p ON (c.codigo_cliente = p.codigo_cliente)
                                 JOIN ingressos i ON (p.codigo_pedido = i.codigo_pedido)
                                 WHERE p.data_fechamento IS NULL
                                 GROUP BY c.nome, p.codigo_pedido;`

    console.clear();
        
    console.log(theme.success(' -----------------------'));
    console.log(theme.success(" | Pedidos no Carrinho |"));
    console.log(theme.success(' -----------------------'));

    console.log();

    if(res.length > 0){

        console.log(`${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('Cód. Pedido'.padEnd(12))} | ${theme.output_bold('Data de Abertura'.padEnd(16))} | ${theme.output_bold('Valor Total'.padEnd(12))} | ${theme.output_bold('Qntd Ingressos'.padEnd(14))}`);
            
        for(const item of res){
            
            const { nome, codigo_pedido, data_abertura, total, qntd_ingressos } =  item
            
            console.log(`${nome.padEnd(32)} | ${codigo_pedido.toString().padEnd(12)} | ${data_abertura.toLocaleDateString('PT-BR').padEnd(16)} | ${theme.success(brlFormatter.format(total).padEnd(12))} | ${qntd_ingressos.toString().padEnd(14)}`);
        }

    } else {
        console.log(theme.error(" Não há registros!"));
    }

    console.log();
    const a = await read_number(" Pressione ENTER para CONTINUAR")

    return

}

export async function list_all_customers_and_their_orders(){

    interface Row {
        nome            : string
        codigo_pedido   : string | null
        data_abertura   : Date   | null
        data_fechamento : Date   | null
        total           : number | null
        qntd_ingressos  : number | null
    }

    const res: Row[] = await sql`SELECT c.nome, p.codigo_pedido, p.data_abertura, p.data_fechamento, SUM(i.preco) AS total, COUNT(i.codigo_ingresso) AS qntd_ingressos FROM clientes c
                                 LEFT JOIN pedidos   p ON (c.codigo_cliente = p.codigo_cliente)
                                 LEFT JOIN ingressos i ON (p.codigo_pedido = i.codigo_pedido)
                                 GROUP BY c.nome, p.codigo_pedido
                                 ORDER BY total;`

    console.clear();
        
    console.log(theme.success(' ----------------------'));
    console.log(theme.success(" | Clientes & Pedidos |"));
    console.log(theme.success(' ----------------------'));

    console.log();

    if(res.length > 0){

        console.log(`${theme.output_bold('Nome'.padEnd(32))} | ${theme.output_bold('Cód. Pedido'.padEnd(12))} | ${theme.output_bold('Data de Abertura'.padEnd(16))} | ${theme.output_bold('Data de Fechamento'.padEnd(16))} | ${theme.output_bold('Valor Total'.padEnd(12))} | ${theme.output_bold('Qntd Ingressos'.padEnd(14))}`);
            
        for(const item of res){
            
            const { nome, codigo_pedido, data_abertura, data_fechamento, total, qntd_ingressos } =  item
            
            console.log(`${nome.padEnd(32)} | ${codigo_pedido? codigo_pedido.toString().padEnd(12) : '---'.padEnd(12)} | ${data_abertura ? data_abertura.toLocaleDateString('PT-BR').padEnd(16) : '---'.padEnd(16)} | ${data_fechamento ? data_fechamento.toLocaleDateString('PT-BR').padEnd(18) : '---'.padEnd(18)} | ${total ? theme.success(brlFormatter.format(total).padEnd(12)) : brlFormatter.format(0).padEnd(12)} | ${qntd_ingressos ? qntd_ingressos.toString().padEnd(14) : '0'.padEnd(14)}`);
        }

    } else {
        console.log(theme.error(" Não há registros!"));
    }

    console.log();
    const a = await read_number(" Pressione ENTER para CONTINUAR")

    return

}

export async function list_events_their_tickets_and_total_value(){

    interface Row {
        titulo           : string
        qntd_vendidos    : number
        preco_unitario   : number | null
        faturado         : number | null
    }

    const res: Row[] = await sql`SELECT e.titulo, COUNT(i.*) AS qntd_vendidos, i.preco AS preco_unitario, SUM(i.preco) AS faturado FROM eventos e
                                 LEFT JOIN (SELECT * FROM ingressos WHERE data_compra IS NOT NULL) AS i 
                                 ON (e.codigo_evento = i.codigo_evento)
                                 LEFT JOIN (SELECT * FROM pedidos WHERE data_fechamento IS NOT NULL) AS p
                                 ON (i.codigo_pedido = p.codigo_pedido)
                                 GROUP BY e.titulo, i.preco
                                 ORDER BY SUM(i.preco);`

    console.clear();
        
    console.log(theme.success(' ---------------------------------------------'));
    console.log(theme.success(" | Eventos, Ingressos Vendidos e Faturamento |"));
    console.log(theme.success(' ---------------------------------------------'));

    console.log();

    if(res.length > 0){

        console.log(`${theme.output_bold('Evento'.padEnd(32))} | ${theme.output_bold('Qntd. Ingressos Vendidos'.padEnd(24))} | ${theme.output_bold('Valor Unitário'.padEnd(16))} | ${theme.output_bold('Faturamento'.padEnd(16))}`);
            
        for(const item of res){
            
            const { titulo, qntd_vendidos, preco_unitario, faturado } =  item
            
            console.log(`${titulo.padEnd(32)} | ${qntd_vendidos.toString().padEnd(24)} | ${preco_unitario ? theme.success(brlFormatter.format(preco_unitario).padEnd(16)) : '---'.padEnd(16)} | ${faturado ? theme.success(brlFormatter.format(faturado).padEnd(16)) : '---'.padEnd(16)}`);
        }

    } else {
        console.log(theme.error(" Não há registros!"));
    }

    console.log();
    const a = await read_number(" Pressione ENTER para CONTINUAR")

    return

}

