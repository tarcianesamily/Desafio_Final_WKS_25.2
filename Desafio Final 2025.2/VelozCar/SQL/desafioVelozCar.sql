
-- 1. Criando o Banco

CREATE DATABASE desafio_final;

USE desafio_final;

# Tabela clientes
CREATE TABLE Cliente (
	ID_cliente INT NOT NULL AUTO_INCREMENT,
    nome_completo VARCHAR(55) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE,
    data_cadastro DATE NOT NULL,
    PRIMARY KEY(ID_cliente)
);

# Tabela funcionario
CREATE TABLE Funcionario (
	ID_funcionario INT NOT NULL AUTO_INCREMENT,
    nome_completo VARCHAR(150) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    cargo VARCHAR(50),
	PRIMARY KEY(ID_funcionario)
);

# Tabela veiculo
CREATE TABLE Veiculo (
	ID_veiculo INT NOT NULL AUTO_INCREMENT,
    placa VARCHAR(7) UNIQUE NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    cor VARCHAR(30) NOT NULL,
    ano_fabricacao INT NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    status ENUM('disponivel', 'alugado', 'em_manutencao') DEFAULT 'disponivel',
    PRIMARY KEY(ID_veiculo)
);

# Tabela aluguel
CREATE TABLE Aluguel (
	ID_aluguel INT NOT NULL AUTO_INCREMENT,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    valor_total DECIMAL(10,2) NOT NULL,
    status ENUM('ativo', 'finalizado', 'atrasado'),
    ID_cliente INT NOT NULL,
    ID_funcionario INT NOT NULL,
    ID_veiculo INT NOT NULL,
    FOREIGN KEY (ID_cliente) REFERENCES Cliente(ID_cliente),
    FOREIGN KEY (ID_funcionario) REFERENCES Funcionario(ID_funcionario),
    FOREIGN KEY (ID_veiculo) REFERENCES Veiculo(ID_veiculo),
    PRIMARY KEY(ID_aluguel)
);

# Tabela manutencao
CREATE TABLE Manutencao (
	ID_manutencao INT NOT NULL AUTO_INCREMENT,
    data_servico DATE,
    descricao_servico TEXT,
    custo DECIMAL(10,2),
    ID_veiculo INT NOT NULL,
    ID_funcionario_responsavel INT NOT NULL,
    FOREIGN KEY(ID_veiculo) REFERENCES Veiculo(ID_veiculo),
    FOREIGN KEY(ID_funcionario_responsavel) REFERENCES Funcionario(ID_funcionario),
    PRIMARY KEY (ID_manutencao)
);

# Resolvi adicionar a tabela do status da manutencao
ALTER TABLE Manutencao
ADD COLUMN status ENUM('pendente', 'finalizada', 'em_manutencao');

# Tabela pagamento
CREATE TABLE Pagamento (
	ID_pagamento INT NOT NULL AUTO_INCREMENT,
    valor_pagamento DECIMAL(10,2) NOT NULL,
    data_pagamento DATETIME,
    metodo ENUM('cartao_credito', 'pix', 'boleto', 'dinheiro') NOT NULL,
    status ENUM('pendente', 'concluido', 'cancelado'),
    ID_aluguel INT NOT NULL,
    FOREIGN KEY (ID_aluguel) REFERENCES Aluguel(ID_aluguel),
    PRIMARY KEY(ID_pagamento)
);


-- 2. Inserindo os dados

# Inserindo dados na tabela CLIENTE
INSERT INTO Cliente (nome_completo, cpf, endereco, telefone, email, data_cadastro) VALUES
('Taylor Swift', '13415161718', 'Av. Paulista, 303, Bela Vista - São Paulo/SP, 01311-300', '119933334444', 'tayloralisonswift@email.com', '2023-11-20'),
('Angela Ziegler', '14516171819', 'Rua das Laranjeiras, 404, Laranjeiras - Rio de Janeiro/RJ, 22240-006', '219944445555', 'drangela.ziegler@email.com', '2022-08-15'),
('Ana Amari', '16718192021', 'Rua Frei Caneca, 505, Boa Vista - Recife/PE, 50070-010', '819966667777', 'ana.mari@email.com', '2021-03-10'),
('Satya Vaswani', '18920212223', 'Rua João da Mata, 707, Torre - João Pessoa/PB, 58030-210', '839988889999', 'satya.vaswani@email.com', '2024-01-05'),
('Winston da Silva', '19021222324', 'Rua Getúlio Vargas, 808, Tirol - Natal/RN, 59015-000', '84999990000', 'winstonsilva@email.com', '2020-07-22'),
('Reinhardt Wilhelm', '20122232425', 'Rua da Alemanha, 909, Meireles - Fortaleza/CE, 60125-120', '859900001111', 'reinhardt.w@email.com', '2021-05-18'),
('Lena Oxton', '21223242526', 'Rua dos Estados, 1010, Centro - João Pessoa/PB, 58013-000', '839911112222', 'eulenaoxton@email.com', '2025-02-28'),
('Genji Shimada', '22324252627', 'Rua Juarez Távora, 1111, Catolé - Campina Grande/PB, 58410-040', '839922223333', 'genji.shim@email.com', '2022-10-03'),
('Hanzo Shimada', '23425262728', 'Rua Novo Mundo, 1212, Olinda/PE, Varadouro, 53120-050', '819933334444', 'hanzo.shimada@email.com', '2023-04-25'),
('Jesse McCree', '24526272829', 'Rua Velho Oeste, 1313, Centro - João Pessoa/PB, 58020-040', '839944445555', 'mccree@email.com', '2020-09-12'),
('Lucio Correia dos Santos', '25627282930', 'Rua do Samba, 1414, Barra - Salvador/BA, 40140-090', '719955556666', 'lucio.santos@email.com', '2024-06-01'),
('Hannah Song', '26728293031', 'Rua do Sol, 1515, Conde/PB, 58320-000', '839966667777', 'hannahsong@email.com', '2021-12-08'),
('Vivian Costa', '28930313233', 'Rua Toronto, 1717, Savassi - Belo Horizonte/MG, 30140-120', '319988889999', 'vivianchase@email.com', '2022-01-19'),
('Daisy Jones', '30132333435', 'Rua da Banda, 1919, Centro - João Pessoa/PB, 58013-020', '839900001111', 'daisy.jones@email.com', '2023-07-30'),
('Edmond Dantes', '17819202122', 'Rua Monte Cristo, 606, Cabedelo/PB, 58305-090', '839977778888', 'edmond.dantes@email.com', '2024-04-14');

# Inserindo dados na tabela FUNCIONARIO
INSERT INTO Funcionario (nome_completo, cpf, endereco, telefone, email, cargo) VALUES
('Gabriel Monteiro da Costa', '32165498701', 'Av. Epitácio Pessoa, 1000, Manaíra - João Pessoa/PB, 58038-000', '83998887777', 'gabriel.costa@email.com', 'Gerente'),
('Mariana Ferreira Lopes', '65498732102', 'Rua das Trincheiras, 250, Torre - João Pessoa/PB, 58030-220', '83997776666', 'mariana.lopes@email.com', 'Atendente'),
('Thiago Oliveira Ramos', '98732165403', 'Av. Pedro II, 345, Centro - João Pessoa/PB, 58013-000', '83996665555', 'thiago.ramos@email.com', 'Supervisor'),
('Carolina Souza Martins', '15975346804', 'Rua Duque de Caxias, 789, Jardim Cidade Universitária - João Pessoa/PB, 58030-420', '83995554444', 'carolina.martins@email.com', 'Analista Financeiro'),
('Ricardo Almeida Torres', '75315948605', 'Rua São Miguel, 120, Torre - João Pessoa/PB, 58030-250', '83994443333', 'ricardo.torres@email.com', 'Mecânico'),
('Fernanda Barros Lima', '85245696306', 'Av. João Machado, 303, Altiplano - João Pessoa/PB, 58045-000', '83993332222', 'fernanda.lima@email.com', 'Atendente'),
('Diego Henrique Fonseca', '95135785207', 'Rua das Acácias, 50, Bancários - João Pessoa/PB, 58050-060', '83992221111', 'diego.fonseca@email.com', 'Supervisor'),
('Isabela Rocha Pires', '35715925808', 'Rua Rodrigues de Carvalho, 88, Centro - João Pessoa/PB, 58013-110', '83991110000', 'isabela.pires@email.com', 'Atendente'),
('Eduardo Nogueira Prado', '45685215909', 'Rua das Palmeiras, 1200, Mangabeira - João Pessoa/PB, 58040-120', '83999998888', 'eduardo.prado@email.com', 'Analista Financeiro'),
('Patrícia Mendes Cavalcanti', '25845615910', 'Av. Beira Rio, 450, João Pessoa/PB, 58015-250', '83988887766', 'patricia.cavalcanti@email.com', 'Gerente'),
('Carlos Alberto Mendes', '96385274112', 'Rua das Oficinas, 200, Jaguaribe - João Pessoa/PB, 58020-330', '83998880123', 'carlos.mendes@email.com', 'Mecânico'),
('Rafael Souza Lima', '74125896314', 'Av. Industrial, 450, Distrito Industrial - João Pessoa/PB, 58075-000', '83997771234', 'rafael.lima@email.com', 'Mecânico');

# Inserindo dados na tabela VEICULO
INSERT INTO Veiculo (placa, modelo, cor, ano_fabricacao, valor_diaria, status) VALUES
('JKL4M23', 'Honda Civic', 'Prata', 2022, 180.00, 'disponivel'),
('QAZ8P56', 'Toyota Corolla', 'Preto', 2021, 170.00, 'disponivel'),
('WSX1R89', 'Jeep Compass', 'Branco', 2023, 220.00, 'disponivel'),
('EDC7T34', 'Chevrolet Onix', 'Vermelho', 2020, 120.00, 'alugado'),
('RFV5Y90', 'Hyundai HB20', 'Azul', 2019, 110.00, 'disponivel'),
('TGB2U67', 'Fiat Argo', 'Cinza', 2022, 115.00, 'disponivel'),
('YHN9I12', 'Renault Kwid', 'Branco', 2021, 95.00, 'disponivel'),
('UJM3O45', 'Volkswagen T-Cross', 'Verde', 2023, 200.00, 'disponivel'),
('IKL6Z78', 'Chevrolet Tracker', 'Preto', 2022, 210.00, 'alugado'),
('OLP0X11', 'Ford Ka', 'Vermelho', 2018, 100.00, 'disponivel'),
('ZXC7N98', 'Peugeot 208', 'Branco', 2022, 130.00, 'em_manutencao'),
('BNM5K43', 'Nissan Versa', 'Cinza', 2021, 125.00, 'disponivel'),
('VFR3L21', 'Citroen C4', 'Azul', 2020, 140.00, 'disponivel'),
('HGT8R65', 'Kia Rio', 'Prata', 2019, 135.00, 'em_manutencao'),
('PLM1Q54', 'Mitsubishi ASX', 'Preto', 2022, 190.00, 'disponivel'),
('CXZ9E87', 'Volkswagen Polo', 'Amarelo', 2023, 150.00, 'em_manutencao'),
('LKJ4W32', 'Ford Fiesta', 'Vermelho', 2020, 110.00, 'disponivel'),
('MNB6T09', 'Chevrolet Spin', 'Cinza', 2021, 160.00, 'disponivel');

# Inserindo dados na tabela ALUGUEL
INSERT INTO Aluguel (data_inicio, data_fim, valor_total, status, ID_cliente, ID_funcionario, ID_veiculo) VALUES
-- janeiro
('2025-01-05', '2025-01-08', 330.00, 'finalizado', 1, 2, 5),    -- HB20, 110 × 3
('2025-01-10', '2025-01-12', 240.00, 'finalizado', 2, 1, 4),    -- Onix, 120 × 2
-- fevereiro
('2025-02-01', '2025-02-03', 340.00, 'finalizado', 3, 3, 2),    -- Corolla, 170 × 2
('2025-02-10', '2025-02-12', 360.00, 'finalizado', 4, 2, 1),    -- Civic, 180 × 2
-- março
('2025-03-05', '2025-03-08', 660.00, 'finalizado', 5, 1, 8),    -- T-Cross, 220 × 3
-- abril
('2025-04-01', '2025-04-04', 630.00, 'finalizado', 6, 2, 9),    -- Tracker, 210 × 3
-- maio
('2025-05-08', '2025-05-10', 190.00, 'finalizado', 7, 3, 7),    -- Kwid, 95 × 2
-- junho
('2025-06-02', '2025-06-05', 660.00, 'finalizado', 8, 2, 3),    -- Compass, 220 × 3
-- julho
('2025-07-01', '2025-07-03', 250.00, 'finalizado', 9, 1, 12),   -- Versa, 125 × 2
-- agosto
('2025-08-05', '2025-08-08', 570.00, 'finalizado', 10, 3, 15),  -- Mitsubishi ASX, 190 × 3
-- setembro
('2025-09-10', NULL, 345.00, 'ativo', 1, 2, 6),                -- Argo, 115 × 3 (em andamento)
('2025-09-13', NULL, 450.00, 'ativo', 2, 1, 13);               -- Citroen C4, 150 × 3 (em andamento)

# Adicionando um novo aluguel
INSERT INTO Aluguel(data_inicio, data_fim, valor_total, status, ID_cliente, ID_funcionario, ID_veiculo)
VALUES ('2025-09-13', NULL, 300.00, 'ativo', 1, 2, 13);

# Inserindo dados na tabela MANUTENCAO
INSERT INTO Manutencao (data_servico, descricao_servico, custo, ID_veiculo, ID_funcionario_responsavel, status) VALUES
('2025-01-15', 'Troca de bateria', 350.00, 11, 5, 'finalizada'),
('2025-09-10', 'Revisão de freios', 500.00, 14, 11, 'em_manutencao'),
('2025-03-05', 'Troca de óleo', 150.00, 6, 12, 'finalizada'),
('2025-08-12', 'Troca de correia dentada', 900.00, 16, 5, 'em_manutencao'),
('2025-05-08', 'Revisão elétrica completa', 1200.00, 17, 11, 'finalizada'),
(NULL, 'Troca de amortecedores', 1500.00, 18, 12, 'pendente'),
('2025-09-07', 'Pintura geral', 3000.00, 15, 5, 'em_manutencao'),
('2025-08-01', 'Substituição de câmbio', 4500.00, 5, 11, 'finalizada');

# Inserindo dados na tabela PAGAMENTO
INSERT INTO Pagamento (valor_pagamento, data_pagamento, metodo, status, ID_aluguel) VALUES
-- janeiro
(330.00, '2025-01-08 14:30:00', 'cartao_credito', 'concluido', 1),
(240.00, '2025-01-12 10:00:00', 'pix', 'concluido', 2),
-- fevereiro
(340.00, '2025-02-03 09:00:00', 'boleto', 'concluido', 3),
(360.00, '2025-02-12 11:30:00', 'cartao_credito', 'concluido', 4),
-- março
(660.00, '2025-03-08 16:20:00', 'dinheiro', 'concluido', 5),
-- abril
(630.00, '2025-04-04 13:45:00', 'pix', 'concluido', 6),
-- maio
(190.00, '2025-05-10 18:10:00', 'boleto', 'concluido', 7),
-- junho
(660.00, '2025-06-05 09:15:00', 'pix', 'concluido', 8),
-- julho
(250.00, '2025-07-03 15:40:00', 'dinheiro', 'concluido', 9),
-- agosto
(570.00, '2025-08-08 12:00:00', 'cartao_credito', 'concluido', 10),
-- setembro (ativos → pendentes)
(345.00, NULL, 'pix', 'pendente', 11),
(450.00, NULL, 'boleto', 'pendente', 12);


-- 3. Updates

# Atualizações na tabela CLIENTE
UPDATE Cliente
SET email = 'jessemccree@email.com'
WHERE cpf = '24526272829';

UPDATE Cliente
SET telefone = '8496290050'
WHERE cpf = '19021222324';

# Atualizações na tabela FUNCIONARIO
UPDATE Funcionario
SET telefone = '83988195987'
WHERE cpf = '95135785207';

UPDATE Funcionario
SET endereco = 'Rua Severino Camelo, 456, Bairro Castelo Branco, João Pessoa - PB'
WHERE cpf = '85245696306';

# Atualizações na tabela VEICULO
UPDATE Veiculo -- estava em manutenção e agora está disponível
SET status = 'disponivel'
WHERE placa = 'ZXC7N98';

UPDATE Veiculo
SET status = 'em_manutencao'
WHERE ID_veiculo = 10;

UPDATE Veiculo
SET status = 'alugado'
WHERE ID_veiculo = 13;

# Atualizações na tabela ALUGUEL
UPDATE Aluguel 
SET status = 'finalizado',
	data_fim = '2025-09-13'
WHERE ID_veiculo = 6;

UPDATE Aluguel 
SET status = 'finalizado',
	data_fim = '2025-09-15'
WHERE ID_veiculo = 9;

# Atualizações na tabela MANUTENCAO
UPDATE Manutencao
SET status = 'finalizada' -- estava em manutenção
WHERE ID_veiculo = 14;

UPDATE Manutencao
SET status = 'em_manutencao', -- esse estava com manutenção pendente
	data_servico = '2025-09-13'
WHERE ID_veiculo = 18;


-- 4. Consultas

# Consultas de Verificação Simples
SELECT * FROM Cliente;
SELECT * FROM Funcionario;
SELECT * FROM Veiculo;
SELECT * FROM Aluguel;
SELECT * FROM Manutencao;
SELECT * FROM Pagamento;

-- AGREGAÇÃO/AGRUPAMENTO | JOINS --

# JOIN para saber quantos carros estão alugados agora em setembro
SELECT COUNT(v.ID_veiculo) AS alugados_setembro
FROM Aluguel a
JOIN Veiculo v ON a.ID_veiculo = v.ID_veiculo
WHERE a.status = 'ativo'
  AND MONTH(a.data_inicio) = 9
  AND YEAR(a.data_inicio) = 2025;

# JOIN para mostrar quantos aluguéis cada cliente fez
SELECT c.nome_completo, COUNT(a.ID_aluguel) AS total_alugueis
FROM Cliente c
LEFT JOIN Aluguel a ON c.ID_cliente = a.ID_cliente
GROUP BY c.ID_cliente
ORDER BY total_alugueis DESC;

# Receita mensal considerando apenas pagamentos concluídos
SELECT 
    MONTH(p.data_pagamento) AS mes,
    SUM(p.valor_pagamento) AS receita_total
FROM Pagamento p
WHERE p.status = 'concluido'
  AND YEAR(p.data_pagamento) = 2025
GROUP BY mes
ORDER BY mes;

# Entendendo de qual estado os clientes estão vindo
SELECT 
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(c.endereco, '/', -1), ',', 1)) AS estado,
    COUNT(a.ID_aluguel) AS total_alugueis
FROM Cliente c
JOIN Aluguel a ON c.ID_cliente = a.ID_cliente
GROUP BY estado
ORDER BY total_alugueis DESC;
