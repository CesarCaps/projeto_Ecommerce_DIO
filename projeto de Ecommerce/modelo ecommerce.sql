create database DIO;
use DIO;

-- tabela cliente
create table cliente (
	id_cliente int primary key auto_increment,
    primeiro_nome varchar(20) not null,
    sobrenome varchar (20) not null,
	tipo_cliente enum('PF', 'PJ') not null
);
alter table cliente auto_increment = 1;

-- cliente PF
create table cliente_PF(
	id_cliente int primary key,
    CPF char(15) not null unique,
    data_nascimento date,
    constraint fk_cliente_pf foreign key(id_cliente) references cliente(id_cliente)
);
alter table cliente_PF auto_increment = 1;

-- cliente PJ
create table cliente_PJ(
	id_cliente int primary key,
    CNPJ char(20) not null,
    razao_social varchar(100),
    constraint fk_cliente_pj foreign key (id_cliente) references cliente(id_cliente)
);
alter table cliente_PJ auto_increment = 1;

-- produto
create table produto(
	id_produto int primary key auto_increment,
    nome_produto varchar(100) not null,
    categoria enum('eletrônico', 'roupa', 'brinquedos', 'alimento', 'moveis') not null,
    avaliação float default 0,
    preço float not null
);
alter table produto auto_increment =  1;

-- fornecedor
create table fornecedor(
	id_fornecedor int primary key auto_increment,
    razão_social varchar(100) not null,
    nome_fantasia varchar(100),
    CNPJ char(20) not null,
    endereço varchar(100),
    telefone char(15)
);
alter table fornecedor auto_increment = 1;

-- vendedor
create table vendedor(
	id_vendedor int auto_increment primary key,
    nome_vendedor varchar(100) not null,
    CPF char(15) not null,
    contato char(11)
);
alter table vendedor auto_increment = 1;

-- pedidos
create table pedido(
	id_pedido int auto_increment primary key,
    id_vendedor int,
    id_cliente int,
    data_pedido datetime default current_timestamp,
    constraint fk_pedido_cliente foreign key (id_cliente) references cliente(id_cliente),
    constraint fk_pedido_vendedor foreign key (id_vendedor) references vendedor(id_vendedor)
);
alter table pedido auto_increment = 1;

-- pedido de compra
create table pedido_compra(
	id_pedido_compra int auto_increment primary key,
    id_produto_comprar int not null,
    id_fornecedor int,
    constraint fk_produto foreign key (id_produto_comprar) references produto(id_produto),
    constraint fk_fornecedor foreign key (id_fornecedor) references fornecedor(id_fornecedor)
);
alter table pedido_compra auto_increment = 1;

-- produto pedido
create table produto_pedido(
	id_produto_pedido int primary key auto_increment,
    id_produto int,
    id_pedido int,
    preço float not null,
    quantidade int default 1,
    constraint fk_produto_pedido foreign key (id_produto) references produto(id_produto),
    constraint fk_pedido_produto foreign key(id_pedido) references pedido(id_pedido)
);
alter table produto_pedido auto_increment = 1;

-- pagamento
create table pagamento(
	id_pagamento int auto_increment primary key,
    id_pedido int not null,
    valor_compra float not null,
    forma_pagamento enum('credito', 'debito', 'pix', 'boleto'),
    constraint fk_pagamento_pedido foreign key (id_pedido) references pedido(id_pedido)
);

-- entrega
create table entrega(
	id_entrega int auto_increment primary key,
    id_pedido int,
    codigo_rastreio varchar(50),
    status_entrega enum('preparando', 'enviado', 'em_transporte', 'entregue'),
    data_envio datetime,
    data_entrega datetime,
    constraint fk_entrega_pedido foreign key (id_pedido) references pedido(id_pedido)
);
alter table entrega auto_increment = 1;

