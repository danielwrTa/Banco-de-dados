CREATE DATABASE academia_bd;
USE academia_bd;

CREATE TABLE alunos(
	id_aluno int not null auto_increment PRIMARY KEY,
    nome_aluno varchar(200) not null,
    CPF_aluno varchar(11) not null,
    endereco_aluno varchar(200) not null,
    telefone_aluno varchar(20) not null,
    email_aluno varchar(200) not null
	);
    
CREATE TABLE intrutor(
	id_intrutor int not null auto_increment PRIMARY KEY,
    nome_intrutor varchar(200) not null,
    CPF_intrutor varchar(11) not null,
    endereco_intrutor varchar(200) not null,
    telefone_intrutor varchar(20) not null,
    email__intrutor varchar(200) not null
    );
    
CREATE TABLE plano (
	id_plano int not null auto_increment PRIMARY KEY,
    nome_plano varchar(200) not null,
    duracao datetime not null,
    valor DECIMAL not null
    );
    

    
CREATE TABLE  Pagamentos(
	id_pagamentos int not null PRIMARY KEY	,
    id_aluno int not null,
    id_plano int not null,
    data_pagamento datetime not null,
    valor_pagamento DECIMAL not null,
	foreign key (id_aluno) REFERENCES alunos (id_aluno),
    foreign key (id_plano) REFERENCES plano (id_plano)

);

CREATE TABLE exercicios (
	id_exercicios int not null auto_increment PRIMARY KEY,
    grupo_muscular varchar(200) not null,
    descricao varchar(200) not null
   
    );
    
CREATE TABLE frequencia(
	id_frequencia int not null auto_increment PRIMARY KEY,
    id_plano int not null,
    data_hora_entrada datetime not null,
    data_hora_entrada datetime not null,
    foreign key (id_plano) REFERENCES plano(id_plano)
    
);

CREATE TABLE maquinas(
	id_maquina int not null auto_increment PRIMARY KEY,
    nome_maquina int not null,
    tipo_maquina varchar(200) not null,
    fabricante varchar(200) not null,
    data_compra datetime not null
    
);




    

