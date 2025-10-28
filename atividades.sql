CREATE TABLE marcas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    site VARCHAR(100),
    telefone VARCHAR(15),
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP
);  
CREATE TABLE produtos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    estoque INTEGER NOT NULL DEFAULT 0,
    id_marca INTEGER NOT NULL,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_marca) REFERENCES marcas(id) ON DELETE CASCADE
);


CREATE INDEX idx_produtos_nome ON produtos (nome);

INSERT into marcas (
nome,site, telefone)
VALUES
('TechSolutions', 'www.techsolutions.com', '(11) 3456-7890'),
('EcoLife', 'www.ecolife.com.br', '(21) 2345-6789'),
('FashionStyle', 'www.fashionstyle.com', '(31) 4567-8901'),
('HomeComfort', 'www.homecomfort.com.br', '(48) 3456-7890'),
('AutoMasters', 'www.automasters.net', '(51) 2345-6789'),
('HealthPlus', 'www.healthplus.com', '(61) 4567-8901'),
('SmartGadgets', 'www.smartgadgets.com.br', '(85) 3456-7890'),
('BookWorld', 'www.bookworld.com', '(19) 2345-6789'),
('SportEnergy', 'www.sportenergy.com.br', '(47) 4567-8901'),
('FoodDelight', 'www.fooddelight.net', '(32) 3456-7890'),
('BuildTech', 'www.buildtech.com', '(54) 2345-6789'),
('BeautyCare', 'www.beautycare.com.br', '(67) 4567-8901'),
('EduSmart', 'www.edusmart.net', '(81) 3456-7890'),
('TravelExperts', 'www.travelexperts.com', '(98) 2345-6789'),
('PetLove', 'www.petlove.com.br', '(27) 4567-8901'),
('OfficePro', 'www.officepro.net', '(62) 3456-7890'),
('MusicHub', 'www.musichub.com', '(71) 2345-6789'),
('GameZone', 'www.gamezone.com.br', '(83) 4567-8901'),
('CleanHome', 'www.cleanhome.net', '(41) 3456-7890'),
('FitnessPlus', 'www.fitnessplus.com', '(84) 2345-6789'),
('TechInnovate', 'www.techinnovate.com.br', '(69) 4567-8901'),
('NatureFresh', 'www.naturefresh.net', '(53) 3456-7890'),
('UrbanStyle', 'www.urbanstyle.com', '(96) 2345-6789'),
('SafeGuard', 'www.safeguard.com.br', '(79) 4567-8901'),
('QuickServe', 'www.quickserve.net', '(86) 3456-7890'),
('CreativeMinds', 'www.creativeminds.com', '(45) 2345-6789'),
('GreenLife', 'www.greenlife.com.br', '(17) 4567-8901'),
('PowerTools', 'www.powertools.net', '(24) 3456-7890'),
('LuxuryLiving', 'www.luxuryliving.com', '(92) 2345-6789'),
('KidsWorld', 'www.kidsworld.com.br', '(35) 4567-8901'),
('SmartHome', 'www.smarthome.net', '(68) 3456-7890'),
('ProFitness', 'www.profitness.com', '(73) 2345-6789'),
('EcoFriendly', 'www.ecofriendly.com.br', '(49) 4567-8901'),
('TechGurus', 'www.techgurus.net', '(87) 3456-7890'),
('StyleTrend', 'www.styletrend.com', '(94) 2345-6789'),
('HomeEssentials', 'www.homeessentials.com.br', '(28) 4567-8901'),
('AutoCare', 'www.autocare.net', '(65) 3456-7890'),
('HealthFirst', 'www.healthfirst.com', '(38) 2345-6789'),
('GadgetWorld', 'www.gadgetworld.com.br', '(57) 4567-8901'),
('BookLovers', 'www.booklovers.net', '(89) 3456-7890'),
('SportGear', 'www.sportgear.com', '(46) 2345-6789'),
('TastyBites', 'www.tastybites.com.br', '(93) 4567-8901'),
('ConstructPro', 'www.constructpro.net', '(75) 3456-7890'),
('BeautySpot', 'www.beautyspot.com', '(82) 2345-6789'),
('LearnFast', 'www.learnfast.com.br', '(39) 4567-8901'),
('TravelWise', 'www.travelwise.net', '(56) 3456-7890'),
('PetCare', 'www.petcare.com', '(91) 2345-6789'),
('OfficeMax', 'www.officemax.com.br', '(74) 4567-8901'),
('SoundSystem', 'www.soundsystem.net', '(88) 3456-7890'),
('PlayTech', 'www.playtech.com', '(95) 2345-6789');

INSERT INTO produtos (nome, preco, estoque, id_marca)
VALUES
('Smartphone Galaxy Pro', 1899.90, 25, 1),
('Notebook Ultra Slim', 3250.00, 12, 1),
('Shampoo Natural 500ml', 24.90, 80, 2),
('Vestido Floral Verão', 129.90, 35, 3),
('Sofá Retrátil 3 Lugares', 1850.00, 8, 4),
('Pneu Aro 15 185/65', 280.00, 40, 5),
('Vitamina C 1000mg 120caps', 45.50, 50, 6),
('Fone Bluetooth Noise Cancel', 229.90, 30, 7),
('Livro Aprendendo SQL', 75.00, 20, 8),
('Tênis Corrida Profissional', 289.90, 25, 9);


SELECT id, nome FROM marcas WHERE id 
> 1;

CREATE TABLE produtos_apple (
  nome varchar (150) NOT NULL,
  estoque INTEGER DEFAULT 0);
  

INSERT INTO produtos_apple
SELECT nome, estoque FROM produtos WHERE id_marca = 1;

DROP TABLE produtos_apple;

SELECT id, nome FROM marcas WHERE id 
> 1;

CREATE TABLE produtos_apple (
  nome varchar (150) NOT NULL,
  estoque INTEGER DEFAULT 0);
  

INSERT INTO produtos_apple
SELECT nome, estoque FROM produtos WHERE id_marca = 1;

DROP TABLE produtos_apple;
----------------------------------------------------------------------------------
--                                  Atividades                                  --
----------------------------------------------------------------------------------

-- 1.1 Listar todas as marcas
SELECT * FROM marcas;
-- 1.2 Listar todos os produtos 
SELECT * FROM produtos;
-- 1.3 Mostrar apenas nome e preço dos produtos
SELECT nome,preco from produtos;
-- 1.4 Contar quantas marcas existem
SELECT COUNT (nome)
FROM marcas;
-- 1.5 Contar quantos produtos existem
SELECT count (nome)
FROM produtos;
-- 2.1 Produtos com preço maior que R$ 100
SELECT * from produtos WHERE preco> 100;
-- 2.2 Produtos com estoque menor que 20
SELECT * from produtos WHERE estoque< 20;
-- 2.3 Marcas que começam com 'Tech'
SELECT * FROM marcas WHERE nome LIKE'Tech%';
-- 2.4 Produtos da marca 'TechSolutions' (id = 1)
SELECT * FROM marcas WHERE id = 1;
-- 2.5 Produtos entre R$ 50 e R$ 200
SELECT * from produtos WHERE preco> 50 AND preco< 200;
-- 3.1 Listar produtos com nome da marca
SELECT nome FROM produtos;
-- 3.2 Mostrar: produto, preço, estoque, nome da marca
SELECT id, preco, estoque, nome FROM produtos;
-- 3.3 Produtos da categoria 'Eletrônicos' (marcas Tech)
SELECT id from marcas WHERE nome LIKE 'Tech%';
-- id: 1,21,34
SELECT * from produtos WHERE id_marca IN(1,21,34);
-- 3.4 Marcas que não têm produtos cadastrados

-- 4.1 Preço médio dos produtos
-- 4.2 Total de estoque por marca
-- 4.3 Marca com maior número de produtos
-- 4.4 Valor total em estoque (preço × estoque)
-- 4.5 Preço médio por marca
-- 5.1 Produtos com preço acima da média
-- 5.2 Marcas que têm produtos com estoque zero
-- 5.3 Produtos da marca com maior número de produtos
-- 6.1 Produtos cadastrados hoje
-- 6.2 Ordenar produtos por data de criação (mais recentes primeiro)
-- 6.3 Marcas criadas no último mês
-- 7.1 Adicionar 5 novos produtos
-- 7.2 Adicionar 3 novas marcas
-- 7.3 Inserir produtos usando SELECT (como você fez com produtos_apple)
-- 8.1 Aumentar todos os preços em 10%
-- 8.2 Zerar estoque dos produtos mais caros
-- 8.3 Corrigir telefone de uma marca específica
-- 9.1 Excluir produtos com estoque zero
-- 9.2 Excluir marcas sem produtos
-- 9.3 Limpar tabela temporária (como produtos_apple)
-- 10.1 Ranking de marcas por valor total em estoque
-- 10.2 Produtos que representam 80% do valor total em estoque
-- 10.3 Relatório completo: marca, total produtos, valor estoque, preço médio
-- 11.1 Criar índice para busca por preço
-- 11.2 Criar índice para busca por data
-- 11.3 Analisar performance das consultasmarcasmarcas
-- 12.1 Transferir estoque entre produtos
-- 12.2 Atualizar preços com rollback em caso de erro
-- 12.3 Backup de dados importantes
-- 13.1 View para relatório de produtos
-- 13.2 Relatório diário de novos cadastros
-- 13.3 Alertas para estoque baixo
-- 13.4 Dashboard com principais métricas