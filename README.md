# Clone Ticketmaster - Projeto Banco de Dados I

Plataforma de Venda de Ingressos e Gestão de Eventos (Clone do Ticketmaster)

1. Texto Conceitual do Domínio

Deseja-se construir um aplicativo para compra de ingressos de eventos. Cada cliente terá um cadastro com nome, email, senha e data de nascimento cadastrados, e poderão realizar diversos pedidos, que possuem data de abertura, para o cliente poder inserir os itens ao pedido, e uma data de fechamento, quando o pedido é encerrado. Cada pedido pode conter ingressos de diversos eventos. Cada ingresso deve conter o preço unitário, o número do assento, se o evento for em um teatro ou estádio por exemplo, e o setor, caso seja em um local com diversos setores.

Cada ingresso está associado a um evento, que possui um titulo, a descrição do evento, o endereço do local, a data e horário de realização e a classificação etária do evento.

Um evento é planejado por um organizador, que possuem um cnpj, um nome e um telefone.

Cada evento contém a participação de um ou mais artistas, cada artista possui um nome, mas podem ser individuais, com cpf, e data de nascimento, ou uma banda, possuindo um cnpj.

2. Esquema Conceitual - Modelo Entidade Relacionamento

[Modelo Relacional - Clone da Ticketmaster](diagrams/modelo_relacional.png)

3. Esquema Lógico Relacional

Clientes(#codigo_cliente, email, senha, nome, data_nascimento);
Pedidos(#codigo_pedido, &codigo_cliente, data_abertura, data_fechamento);
Ingressos(#codigo_ingresso, &codigo_evento, [&codigo_pedido], preco, [numero_assento], [setor], [data_compra]);

Organizadores(#codigo_organizador, cnpj, nome, telefone);

Eventos(#codigo_evento, &codigo_organizador, titulo, descricao, data, horario, classificacao, pais, cidade, rua, numero);

Apresentacoes(#&codigo_evento, #&codigo_artista, data_apresentacao, horario_apresentacao);

Artistas(#codigo_artista, nome, [cpf], [cnpj], [data_nascimento]);

[Dicionário de Dados](https://docs.google.com/spreadsheets/d/1qM0Uo2d_JdSRl3nsp08evWAcLc9RgVjIs1dhumkhCJw/edit?usp=sharing)
