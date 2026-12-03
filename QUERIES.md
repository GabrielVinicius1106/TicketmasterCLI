1. Selecionar nomes dos artistas, títulos dos eventos onde irão se apresentar, e a data e horário de sua apresentação. Ordenar por data do evento

```sql
SELECT ar.nome, e.titulo, ap.data_apresentacao, ap.horario_apresentacao  FROM artistas ar
JOIN apresentacoes ap ON (ar.codigo_artista = ap.codigo_artista)
JOIN eventos e        ON (ap.codigo_evento  = e.codigo_evento)
ORDER BY ap.data_apresentacao ASC, ap.horario_apresentacao ASC;
```

2. Selecionar os pedidos de clientes que não foram fechados ainda (estão no carrinho)

```sql
SELECT p.codigo_pedido, c.nome FROM pedidos p
JOIN clientes c ON (p.codigo_cliente = c.codigo_cliente)
WHERE p.data_fechamento IS NULL;
```


3. Listar todos os clientes, seus pedidos, valor total de cada pedido e quantidade de ingressos

```sql
SELECT 
c.nome, 
p.codigo_pedido, 
p.data_abertura, 
p.data_fechamento, 
SUM(i.preco) AS total, 
COUNT(i.codigo_ingresso) AS qntd_ingressos 
FROM clientes c
LEFT JOIN pedidos   p ON (c.codigo_cliente = p.codigo_cliente)
LEFT JOIN ingressos i ON (p.codigo_pedido = i.codigo_pedido)
GROUP BY c.nome, p.codigo_pedido
ORDER BY total;
```

4. Listar todos os eventos em que foram vendidos ingressos, a quantidade de ingressos vendidos, valor total faturado em cada evento e o preço do ingresso unitário

```sql
SELECT e.titulo, COUNT(i.*) AS qntd_vendidos, SUM(i.preco) AS faturado, i.preco AS preco_unitario FROM eventos e
LEFT JOIN (SELECT * FROM ingressos WHERE data_compra IS NOT NULL) AS i 
ON (e.codigo_evento = i.codigo_evento)
LEFT JOIN (SELECT * FROM pedidos WHERE data_fechamento IS NOT NULL) AS p
ON (i.codigo_pedido = p.codigo_pedido)
GROUP BY e.titulo, i.preco
ORDER BY SUM(i.preco);
```