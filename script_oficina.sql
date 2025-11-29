CREATE DATABASE mecanica;
USE mecanica;
CREATE TABLE cliente (
    Idcliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(100) NOT NULL,
    telefone_cliente VARCHAR(13),
    email_cliente VARCHAR(100),
    CPF_cliente CHAR(11) UNIQUE, 
    CNPJ_cliente CHAR(14) UNIQUE
);

CREATE TABLE equipe_mecanica (
    IdEquipe_mecanica INT PRIMARY KEY AUTO_INCREMENT,
    nome_equipe VARCHAR(50) UNIQUE NOT NULL,
    descricao_equipe TEXT
);

CREATE TABLE servico (
    Idservico INT PRIMARY KEY AUTO_INCREMENT,
    valor_mao_obra DECIMAL(10, 2) NOT NULL,
    nome_servico VARCHAR(100) NOT NULL,
    descricao_servico TEXT 
);

CREATE TABLE fornecedor_pecas (
    Idfornecedor_pecas INT PRIMARY KEY AUTO_INCREMENT,
    localizacao_fornecedor VARCHAR(225),
    CNPJ_fornecedor CHAR(14) NOT NULL UNIQUE,
    contato_fornecedor VARCHAR(13)
);

CREATE TABLE veiculo (
    Idveiculo INT PRIMARY KEY AUTO_INCREMENT,
    Idcliente INT NOT NULL, 
    placa_veiculo CHAR(7) NOT NULL UNIQUE, 
    marca_veiculo VARCHAR(20) NOT NULL,
    modelo_veiculo VARCHAR(200) NOT NULL,
    ano_veiculo YEAR, 
    descriçao_veiculo TEXT,
    FOREIGN KEY (Idcliente) REFERENCES cliente(Idcliente)
);

CREATE TABLE Mecanico (
    idMecanico INT PRIMARY KEY AUTO_INCREMENT,
    IdEquipe_mecanica INT NOT NULL,
    Nome_Mecanico VARCHAR(200) NOT NULL,
    Funcao VARCHAR(100),
    CPF CHAR(11) UNIQUE,
    data_contratacao DATE,
    FOREIGN KEY (IdEquipe_mecanica) REFERENCES equipe_mecanica(IdEquipe_mecanica)
);

CREATE TABLE peças (
    idPeças INT PRIMARY KEY AUTO_INCREMENT,
    idFornecedor_Pecas INT NOT NULL,
    nome_peca VARCHAR(100) NOT NULL,
    valor_custo DECIMAL(10, 2),
    valor_venda_sugerido DECIMAL(10, 2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    FOREIGN KEY (idFornecedor_Pecas) REFERENCES fornecedor_pecas(Idfornecedor_pecas)
);

CREATE TABLE Endereco (
    idEndereco INT PRIMARY KEY AUTO_INCREMENT,
    idClientes INT, 
    Idfornecedor_pecas INT, 
    Logradouro VARCHAR(255) NOT NULL,
    Numero VARCHAR(10) NOT NULL,
    Bairro VARCHAR(100),
    Cidade VARCHAR(100) NOT NULL,
    Estado CHAR(2) NOT NULL,
    CEP CHAR(9),
    
    FOREIGN KEY (idClientes) REFERENCES cliente(Idcliente),
    FOREIGN KEY (Idfornecedor_pecas) REFERENCES fornecedor_pecas(Idfornecedor_pecas)
);

-- OS (Ordem de Serviço FKs para CLIENTE, VEICULO e EQUIPE_MECANICA)
CREATE TABLE OS (
    idOS INT PRIMARY KEY AUTO_INCREMENT,
    data_abertura DATE NOT NULL,
    data_conclusao DATE,
    data_limite DATE NOT NULL,
    status_OS ENUM(
        'ABERTA', 
        'AGUARDANDO ANALISE', 
        'EM ANDAMENTO', 
        'AGUARDANDO PEÇA', 
        'FINALIZADA', 
        'ENTREGUE', 
        'CANCELADA'
    ) NOT NULL DEFAULT 'ABERTA',
    Valor_total_servico DECIMAL(10, 2),
    status_pagamento VARCHAR(45) NOT NULL DEFAULT 'PENDENTE',
    metodo_pagamento VARCHAR(45),
    data_pagamento DATE,
    
    idClientes INT NOT NULL,
    idVeiculo INT NOT NULL,
    IdEquipe_mecanica INT,
    
    FOREIGN KEY (idClientes) REFERENCES cliente(Idcliente),
    FOREIGN KEY (idVeiculo) REFERENCES veiculo(Idveiculo),
    FOREIGN KEY (IdEquipe_mecanica) REFERENCES equipe_mecanica(IdEquipe_mecanica)
);

-- TABELAS DE ASSOCIAÇÃO (N:M)

-- OS_SERVICO N:M entre OS e SERVICO
CREATE TABLE Os_servico (
    IdOs INT NOT NULL,
    Idservico INT NOT NULL,
    valor_servico_cobrado DECIMAL(10 , 2 ) NOT NULL,
    observacao TEXT,
    
    PRIMARY KEY (IdOs , Idservico),
    FOREIGN KEY (IdOs) REFERENCES OS (IdOS),
    FOREIGN KEY (Idservico) REFERENCES servico (Idservico)
);

CREATE TABLE Os_peca (
    IdOS INT NOT NULL,
    Idpeca INT NOT NULL,
    
    quantidade_peca INT NOT NULL,
    valor_unitario_peca DECIMAL (10,2) NOT NULL,
    
    PRIMARY KEY (IdOs, Idpeca),
    FOREIGN KEY (IdOS) REFERENCES OS(IdOS),
    FOREIGN KEY (Idpeca) REFERENCES peças(idPeças)
);

-- OS_MECANICO (N:M entre OS e MECANICO)
CREATE TABLE OS_mecanico (
    IdOS INT NOT NULL,
    IdMecanico INT NOT NULL,
    
    horas_trabalhadas DECIMAL (5,2),
    
    PRIMARY KEY (idOS, idMecanico),
    FOREIGN KEY (idOS) REFERENCES OS(idOS),
    FOREIGN KEY (idMecanico) REFERENCES Mecanico(idMecanico)
); 

USE mecanica;
-- inserindo dados ficiticios 
INSERT INTO cliente (nome_cliente, telefone_cliente, email_cliente, CPF_cliente) VALUES
('Ana Clara Souza', '11987654321', 'ana.clara@email.com', '12345678901'), -- ID 1
('Bruno Fernandes', '21998765432', 'bruno.f@email.com', '23456789012'), -- ID 2
('Carlos Alberto ME', '31987612345', 'carlos.alberto@empresa.com', NULL), -- ID 3
('Daniela Lima', '41977778888', 'daniela.l@email.com', '34567890123'); -- ID 4

INSERT INTO equipe_mecanica (nome_equipe, descricao_equipe) VALUES
('Alfa', 'Especializada em motores e câmbios'), -- ID 1
('Beta', 'Especializada em elétrica e eletrônica'), -- ID 2
('Gama', 'Revisões rápidas e diagnósticos'); -- ID 3

INSERT INTO fornecedor_pecas (localizacao_fornecedor, CNPJ_fornecedor, contato_fornecedor) VALUES
('São Paulo - SP', '00112233445566', '1130004000'), -- ID 1
('Curitiba - PR', '99887766554433', '4135006000'); -- ID 2

INSERT INTO servico (valor_mao_obra, nome_servico, descricao_servico) VALUES
(80.00, 'Troca de Óleo e Filtro', 'Serviço padrão de troca de lubrificantes'), -- ID 1
(150.00, 'Alinhamento e Balanceamento', 'Alinhamento da direção e balanceamento das rodas'), -- ID 2
(450.00, 'Revisão Motor - Nível 1', 'Revisão básica de componentes do motor'); -- ID 3


INSERT INTO veiculo (Idcliente, placa_veiculo, marca_veiculo, modelo_veiculo, ano_veiculo) VALUES
(1, 'ABC1234', 'Chevrolet', 'Onix 1.0', '2020'), 
(2, 'DEF5678', 'Ford', 'Ka Sedan', '2018'), 
(3, 'GHI9012', 'Fiat', 'Toro Freedom', '2021'), 
(4, 'JKL3456', 'Volkswagen', 'Gol G6', '2015'); 

INSERT INTO Endereco (idClientes, Idfornecedor_pecas, Logradouro, Numero, Bairro, Cidade, Estado, CEP) VALUES
(1, NULL, 'Rua das Flores', '100', 'Centro', 'São Paulo', 'SP', '01000-000'), 
(NULL, 1, 'Rua do Comércio', '1500', 'Industrial', 'São Paulo', 'SP', '01000-100'); 

INSERT INTO Mecanico (IdEquipe_mecanica, Nome_Mecanico, Funcao, CPF, data_contratacao) VALUES
(1, 'João Silva', 'Chefe de Motor', '11111111111', '2018-05-10'), 
(1, 'Pedro Souza', 'Ajudante Geral', '22222222222', '2020-08-15'), 
(2, 'Maria Oliveira', 'Eletricista Sênior', '33333333333', '2019-03-01'),
(3, 'Felipe Alves', 'Diagnóstico Rápido', '44444444444', '2021-11-20'); 

INSERT INTO peças (idFornecedor_Pecas, nome_peca, valor_custo, valor_venda_sugerido, quantidade_estoque) VALUES
(1, 'Filtro de Óleo 1.0', 15.00, 25.00, 100),
(1, 'Vela de Ignição', 10.00, 18.00, 50), 
(2, 'Pastilha de Freio Dianteira', 80.00, 140.00, 30), 
(2, 'Bateria 60Ah', 300.00, 450.00, 15); 

-- OS Referencia Clientes, Veículos e Equipes
INSERT INTO OS (data_abertura, data_limite, status_OS, idClientes, idVeiculo, IdEquipe_mecanica, Valor_total_servico, status_pagamento) VALUES
('2023-11-01', '2023-11-03', 'FINALIZADA', 1, 1, 3, 230.00, 'PAGO'), -- OS 1
('2023-11-05', '2023-11-10', 'EM ANDAMENTO', 2, 2, 1, NULL, 'PENDENTE'), -- OS 2
('2023-11-15', '2023-11-17', 'AGUARDANDO PEÇA', 4, 4, 2, NULL, 'PENDENTE'), -- OS 3
('2023-11-20', '2023-11-20', 'CANCELADA', 3, 3, 3, 0.00, 'N/A'); -- OS 4

-- Tabelas de Associação (N:M)
INSERT INTO Os_servico (IdOs, Idservico, valor_servico_cobrado, observacao) VALUES
(1, 1, 80.00, 'Óleo sintético 5w-30.'),
(1, 2, 150.00, NULL),
(2, 3, 450.00, 'Revisão padrão, motor ok.'),
(3, 1, 80.00, NULL);

INSERT INTO Os_peca (IdOS, Idpeca, quantidade_peca, valor_unitario_peca) VALUES
(1, 1, 1, 25.00), -- OS 1: 1 Filtro de Óleo
(2, 2, 4, 18.00), -- OS 2: 4 Velas
(3, 3, 2, 140.00); -- OS 3: 2 Pastilhas de Freio

INSERT INTO OS_mecanico (IdOS, IdMecanico, horas_trabalhadas) VALUES
(1, 4, 2.5),  -- Mecânico 4 na OS 1
(2, 1, 5.0),  -- Mecânico 1 na OS 2
(2, 2, 5.0),  -- Mecânico 2 na OS 2
(3, 3, 1.0);  -- Mecânico 3 na OS 3

-- ************************************************************
-- Consultas DML (SELECT

USE mecanica;

-- CONSULTA 1: Lista qual OS, qual cliente, e quem trabalhou nela, somando o tempo total.
SELECT
    OS.idOS,
    C.nome_cliente,
    OS.status_OS,
    M.Nome_Mecanico AS Mecanico_Responsavel,
    OSM.horas_trabalhadas
FROM OS_mecanico OSM
JOIN OS ON OSM.IdOS = OS.idOS
JOIN cliente C ON OS.idClientes = C.Idcliente
JOIN Mecanico M ON OSM.IdMecanico = M.idMecanico
WHERE OS.status_OS = 'EM ANDAMENTO'
ORDER BY OS.idOS, M.Nome_Mecanico;


-- CONSULTA 2: Valor total de peças em estoque e seu custo JOIN, SUM
-- Calcula o valor total de custo e venda sugerido para todo o estoque por fornecedor.
SELECT
    FP.localizacao_fornecedor,
    SUM(P.quantidade_estoque * P.valor_custo) AS Custo_Total_Estoque,
    SUM(P.quantidade_estoque * P.valor_venda_sugerido) AS Venda_Sugerida_Total
FROM peças P
JOIN fornecedor_pecas FP ON P.idFornecedor_Pecas = FP.Idfornecedor_pecas
GROUP BY FP.localizacao_fornecedor
ORDER BY Custo_Total_Estoque DESC;


-- CONSULTA 3: Listar clientes com mais de uma OS 
-- Identifica clientes recorrentes que tiveram mais de uma OS.
SELECT
    C.nome_cliente,
    C.telefone_cliente,
    COUNT(OS.idOS) AS Total_OS
FROM cliente C
JOIN OS ON C.Idcliente = OS.idClientes
GROUP BY C.Idcliente, C.nome_cliente, C.telefone_cliente
HAVING COUNT(OS.idOS) > 1
ORDER BY Total_OS DESC;


-- CONSULTA 4: Relatório de Mão de Obra e Peças para uma OS específica 
-- Combina serviços e peças em um único relatório de faturamento.
SELECT
    'Mão de Obra' AS Tipo,
    S.nome_servico AS Item,
    OSV.valor_servico_cobrado AS Valor_Unitario,
    1 AS Quantidade,
    OSV.valor_servico_cobrado AS Total
FROM Os_servico OSV
JOIN servico S ON OSV.Idservico = S.Idservico
WHERE OSV.IdOs = 1

UNION ALL

SELECT
    'Peça' AS Tipo,
    P.nome_peca AS Item,
    OPC.valor_unitario_peca AS Valor_Unitario,
    OPC.quantidade_peca AS Quantidade,
    (OPC.quantidade_peca * OPC.valor_unitario_peca) AS Total
FROM Os_peca OPC
JOIN peças P ON OPC.Idpeca = P.idPeças
WHERE OPC.IdOS = 1
ORDER BY Tipo, Item;

-- ************************************************************
-- Comandos UPDATE e DELETE
-- ************************************************************

USE mecanica;

-- 1° UPDATE: Mudar o status da OS 3 que tava AGUARDANDO PEÇA para 'EM ANDAMENTO' e atribuir um valor total.
UPDATE OS
SET 
    status_OS = 'EM ANDAMENTO',
    Valor_total_servico = 360.00
WHERE 
    idOS = 3 AND status_OS = 'AGUARDANDO PEÇA';

UPDATE peças
SET 
    valor_venda_sugerido = valor_venda_sugerido * 1.15 
WHERE 
    nome_peca = 'Pastilha de Freio Dianteira' AND idFornecedor_Pecas = 2;

UPDATE Mecanico
SET 
    IdEquipe_mecanica = 2,
    Funcao = 'Auxiliar de Eletricista'
WHERE 
    idMecanico = 2;


-- ****************************
-- COMANDOS DELETE 
-- ****************************
-- 1A. Remove referências da OS 4 (N:M)
DELETE FROM Os_servico WHERE IdOs = 4;
DELETE FROM Os_peca WHERE IdOS = 4;
DELETE FROM OS_mecanico WHERE IdOS = 4;

-- Delete na tabela OS 
DELETE FROM OS
WHERE 
    idOS = 4 AND status_OS = 'CANCELADA';


-- Remove todas as linhas da tabela N:M (Os_peca) que referenciam peças do Fornecedor 2.
DELETE FROM Os_peca 
WHERE Idpeca IN (
    SELECT idPeças FROM peças WHERE idFornecedor_Pecas = 2
);

-- Deleta as linhas de PEÇAS que dependem do Fornecedor 2
UPDATE peças SET quantidade_estoque = 0 WHERE idFornecedor_Pecas = 2; 
DELETE FROM peças WHERE idFornecedor_Pecas = 2;

-- Delete na tabela FORNECEDOR_PECAS
DELETE FROM fornecedor_pecas
WHERE 
    Idfornecedor_pecas = 2 AND CNPJ_fornecedor = '99887766554433';