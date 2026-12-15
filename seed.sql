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
