-- lista de questoes com a resoluçao

-- Liste todos os clientes cadastrados.
select concat(primeiro_nome, sobrenome), tipo_cliente from cliente ;

-- Liste apenas os produtos da categoria eletrônico.
select * from produto where categoria = 'eletronico';

-- Liste clientes do tipo PF.
select * from cliente where tipo_cliente = 'pf';

-- Liste entregas com status entregue.
select * from entrega where status_entrega = 'entregue';

-- Mostre quanto cada cliente já gastou no total.
select c.id_cliente, c.primeiro_nome, c.sobrenome, sum(pp.preço * pp.quantidade) as total_gasto
from cliente C 
join pedido p on p.id_cliente = c.id_cliente
join produto_pedido pp on pp.id_pedido = p.id_pedido
group by c.id_cliente, c.primeiro_nome, c.sobrenome;

-- Mostre o valor do pedido somado com o frete (considere frete fixo 10).
select 
concat(c.primeiro_nome, ' ', c.sobrenome) as nome_completo, 
10 as frete, 
sum(pp.preço * pp.quantidade) + 10 as total
from cliente c 
join pedido p on p.id_cliente = c.id_cliente
join produto_pedido pp on pp.id_pedido = p.id_pedido
group by c.id_cliente, c.primeiro_nome, c.sobrenome;

-- Liste os clientes em ordem alfabética pelo sobrenome.
select concat(primeiro_nome, ' ', sobrenome) from cliente order by sobrenome;

-- Mostre quantos pedidos cada cliente realizou.
select 
concat(c.primeiro_nome, ' ', c.sobrenome) as nome_completo,
count(p.id_pedido) as total_pedidos 
from cliente c
left join pedido p on c.id_cliente = p.id_cliente
group by c.id_cliente, p.id_pedido;

-- Mostre os clientes que já gastaram mais de 3000.
SELECT
    c.id_cliente,
    concat(c.primeiro_nome, ' ',c.sobrenome) as nome_completo,
    SUM(pp.preço * pp.quantidade) AS total_gasto
FROM cliente c
JOIN pedido p           ON p.id_cliente = c.id_cliente
JOIN produto_pedido pp ON pp.id_pedido = p.id_pedido
GROUP BY
    c.id_cliente,
    c.primeiro_nome,
    c.sobrenome
HAVING SUM(pp.preço * pp.quantidade) > 3000;

