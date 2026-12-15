-- Criação das tabelas da locadora de veículos

-- Remove as tabelas caso já existam, para o script poder ser executado novamente
DROP TABLE IF EXISTS locacao;
DROP TABLE IF EXISTS veiculo;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS filial;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS marca;

CREATE TABLE marca (
    id_marca SERIAL PRIMARY KEY,
    nome_marca VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(30) NOT NULL UNIQUE,
    valor_diaria DECIMAL(10,2) NOT NULL CHECK (valor_diaria > 0)
);

CREATE TABLE filial (
    id_filial SERIAL PRIMARY KEY,
    nome_filial VARCHAR(100) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    cidade VARCHAR(80) NOT NULL,
    estado CHAR(2) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    tipo_pessoa CHAR(2) NOT NULL CHECK (tipo_pessoa IN ('PF', 'PJ')),
    documento VARCHAR(14) NOT NULL UNIQUE,
    nome_razao_social VARCHAR(150) NOT NULL,
    cnh VARCHAR(20),
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE veiculo (
    id_veiculo SERIAL PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    chassi VARCHAR(17) NOT NULL UNIQUE,
    modelo VARCHAR(60) NOT NULL,
    cor VARCHAR(30) NOT NULL,
    ano INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL'
        CHECK (status IN ('DISPONIVEL', 'ALUGADO', 'MANUTENCAO')),
    id_marca INT NOT NULL REFERENCES marca(id_marca),
    id_categoria INT NOT NULL REFERENCES categoria(id_categoria),
    id_filial_atual INT NOT NULL REFERENCES filial(id_filial)
);

CREATE TABLE locacao (
    id_locacao SERIAL PRIMARY KEY,
    data_retirada TIMESTAMP NOT NULL,
    data_prevista_devolucao TIMESTAMP NOT NULL,
    data_real_devolucao TIMESTAMP,
    km_inicial INT NOT NULL,
    km_final INT,
    taxa_retorno DECIMAL(10,2) NOT NULL DEFAULT 0,
    valor_total DECIMAL(10,2),
    status_locacao VARCHAR(20) NOT NULL DEFAULT 'ATIVA'
        CHECK (status_locacao IN ('ATIVA', 'FINALIZADA', 'CANCELADA')),
    id_cliente INT NOT NULL REFERENCES cliente(id_cliente),
    id_veiculo INT NOT NULL REFERENCES veiculo(id_veiculo),
    id_filial_retirada INT NOT NULL REFERENCES filial(id_filial),
    id_filial_devolucao INT REFERENCES filial(id_filial),
    CHECK (data_prevista_devolucao >= data_retirada),
    CHECK (data_real_devolucao >= data_retirada),
    CHECK (km_final >= km_inicial)
);
