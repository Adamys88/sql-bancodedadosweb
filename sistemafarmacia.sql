--criar um banco de dados
CREATE DATABASE farmacianova;

--criando a primeira tabela
CREATE TABLE farmacia (
cnpj VARCHAR(14) PRIMARY KEY,
telefone VARCHAR(11) NOT NULL,
nomefarmacia VARCHAR(255) NOT NULL,
rua VARCHAR(255) NOT NULL,
numero CHAR(8) NOT NULL,
complemento VARCHAR(200),
bairro VARCHAR(100) NOT NULL,
cidade VARCHAR(100) NOT NULL,
estado CHAR(2) NOT NULL,
CEP VARCHAR(8) NOT NULL
);

--criando a segunda tabela
CREATE TABLE farmaceutico (
    rg INT PRIMARY KEY,
    nomefarmaceutico VARCHAR(255) NOT NULL,
    cnpj_farmacia VARCHAR(14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia(cnpj)
);

--criando a terceira tabela
CREATE TABLE produto (
    codproduto INT AUTO_INCREMENT PRIMARY KEY,
    quantproduto INT NOT NULL,
    valorproduto DECIMAL(10,2) NOT NULL,
    cnpj_farmacia VARCHAR(14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia(cnpj)
);

--Inserindo um dado na primeira tabela
INSERT INTO farmacia (
  cnpj, telefone, nomefarmacia, rua, numero, complemento,
  bairro, cidade, UF, CEP
) VALUES (
  '12345678000199',
  '11987654321',
  'Farmácia Saúde Total',
  'Rua das Flores',
  '120',
  'Próximo ao hospital',
  'Centro',
  'São Paulo',
  'SP',
  '01001000'
);

--Inserindo vários dados ao mesmo tempo na primeira tabela
INSERT INTO farmacia (
  cnpj, telefone, nomefarmacia, rua, numero, complemento,
  bairro, cidade, UF, CEP
) VALUES
(
  '98765432000188',
  '11991234567',
  'Farmácia Bem Viver',
  'Avenida Paulista',
  '1500',
  'Loja 12',
  'Bela Vista',
  'São Paulo',
  'SP',
  '01310000'
),
(
  '45678912000177',
  '1133445566',
  'Farmácia Popular',
  'Rua Independência',
  '350',
  NULL,
  'Jardim América',
  'Campinas',
  'SP',
  '13020010'
),
(
  '32165498000166',
  '1140098877',
  'Farmácia Vida e Saúde',
  'Rua Rio Branco',
  '890',
  'Esquina com a praça',
  'Centro',
  'Santos',
  'SP',
  '11013001'
);

--Inserindo dois dados na segunda tabela
INSERT INTO farmaceutico (
rg,
nomefarmaceutico,
cnpj_farmacia
) VALUES
(
    123456789,
    'Carlos Henrique Almeida',
    '12345678000199'
),
(
    987654321,
    'Fernanda Souza Lima',
    '98765432000188'
);
 
--Insewrindo quatro dados na terceira tabela
INSERT INTO produto (
    codproduto,
    quantproduto,
    valorproduto,
    cnpj_farmacia
) VALUES
(
    1,
    50,
    12.90,
    '12345678000199'
),
(
    2,
    30,
    25.50,
    '98765432000188'
),
(
    3,
    100,
    8.75,
    '45678912000177'
),
(
    4,
    20,
    45.00,
    '32165498000166'
);

--Alterando o nome de uma coluna existente
ALTER TABLE farmacia
CHANGE estado UF CHAR(2) NOT NULL;

--Deletando as tabelas
DROP TABLE farmacia;
DROP TABLE farmaceutico;
DROP TABLE produto;

--Deletar o banco de dados
DROP DATABASE farmacianova;

