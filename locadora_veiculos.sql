-- Banco de dados: Locadora de Veículos (PostgreSQL)

-- Remove as tabelas caso já existam, para o script poder ser executado novamente
DROP TABLE IF EXISTS locacao;
DROP TABLE IF EXISTS veiculo;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS filial;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS marca;

-- Criação das tabelas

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

-- Dados de teste

INSERT INTO marca (nome_marca) VALUES
('Volkswagen'),
('Toyota'),
('Jeep');

INSERT INTO categoria (nome_categoria, valor_diaria) VALUES
('Econômico', 120.00),
('Sedan', 185.00),
('SUV', 260.00);

INSERT INTO filial (nome_filial, endereco, cidade, estado, telefone) VALUES
('Filial Centro SP', 'Av. Paulista, 1000', 'São Paulo', 'SP', '(11) 3000-1000'),
('Filial Aeroporto', 'Rod. Hélio Smidt, s/n', 'Guarulhos', 'SP', '(11) 3000-2000'),
('Filial Copacabana', 'Av. Atlântica, 500', 'Rio de Janeiro', 'RJ', '(21) 3000-3000');

INSERT INTO cliente (tipo_pessoa, documento, nome_razao_social, cnh, telefone, email) VALUES
('PF', '12345678901', 'Ana Paula Souza', '01234567890', '(11) 99999-1111', 'ana.souza@email.com'),
('PJ', '12345678000199', 'Tech Solutions Ltda', NULL, '(11) 98888-2222', 'contato@techsolutions.com.br');

-- O Polo está na Filial Aeroporto (2) porque foi devolvido lá na locação 1
INSERT INTO veiculo (placa, chassi, modelo, cor, ano, status, id_marca, id_categoria, id_filial_atual) VALUES
('ABC1D23', '9BWZZZ377VT004251', 'Polo Track', 'Branco', 2024, 'DISPONIVEL', 1, 1, 2),
('DEF4G56', '9BRB33BE1P2000123', 'Corolla XEi', 'Prata', 2025, 'ALUGADO', 2, 2, 1),
('HIJ7K89', '988611123PK009876', 'Compass', 'Preto', 2025, 'DISPONIVEL', 3, 3, 2);

INSERT INTO locacao (
    data_retirada, data_prevista_devolucao, data_real_devolucao,
    km_inicial, km_final, taxa_retorno, valor_total, status_locacao,
    id_cliente, id_veiculo, id_filial_retirada, id_filial_devolucao
) VALUES
(
    '2026-12-01 09:00:00', '2026-12-04 09:00:00', '2026-12-04 08:45:00',
    15000, 15420, 80.00, 440.00, 'FINALIZADA',
    1, 1, 1, 2
),
(
    '2026-12-14 10:00:00', '2026-12-18 10:00:00', NULL,
    8200, NULL, 0, NULL, 'ATIVA',
    2, 2, 1, NULL
);
