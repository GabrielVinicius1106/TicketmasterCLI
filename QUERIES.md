1. Selecionar nomes dos artistas, títulos dos eventos onde irão se apresentar, e a data e horário de sua apresentação. Ordenar por data do evento

```sql
SELECT ar.nome, e.titulo, ap.data_apresentacao, ap.horario_apresentacao  FROM artistas ar
JOIN apresentacoes ap ON (ar.codigo_artista = ap.codigo_artista)
JOIN eventos e        ON (ap.codigo_evento  = e.codigo_evento)
ORDER BY ap.data_apresentacao ASC, ap.horario_apresentacao ASC;
```