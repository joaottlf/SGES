-- Active: 1755345910712@@localhost@3306@sges
-- ##########################################
-- Deleção segura do banco de dados, criação e seleção
DROP DATABASE IF EXISTS SGES;
CREATE DATABASE SGES;
USE SGES;
-- ##########################################

-- ##########################################
-- Criação da tabela usuários
CREATE TABLE USERS (
    id_users INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    name_users VARCHAR(255) NOT NULL,
    cpf_users VARCHAR(11) NOT NULL UNIQUE,
    email_users VARCHAR(255) NOT NULL UNIQUE,
    password_users VARCHAR(255) NOT NULL,
    type_users ENUM("administrator", "seller", "validator") NOT NULL,
    deleted TINYINT NOT NULL DEFAULT 0
);
-- ##########################################

-- ##########################################
-- Criação da tabela clientes
CREATE TABLE CLIENTS (
    id_clients INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    name_clients VARCHAR(255) NOT NULL,
    cpf_clients VARCHAR(11) NOT NULL UNIQUE,
    email_clients VARCHAR(255) NOT NULL UNIQUE,
    deleted TINYINT NOT NULL DEFAULT 0
);
-- ##########################################

-- ##########################################
-- Criação da tabela eventos
CREATE TABLE events (
    id_events INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    name_events VARCHAR(255) NOT NULL UNIQUE,
    date_events DATE NOT NULL,
    start_events TIME NOT NULL,
    end_events TIME NOT NULL,
    capacity_events INT UNSIGNED NOT NULL,
    deleted TINYINT NOT NULL DEFAULT 0
);
-- ##########################################

-- ##########################################
-- Criação da tabela setores
CREATE TABLE sectors (
    id_sectors INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    name_sectors VARCHAR(255) NOT NULL UNIQUE,
    capacity_sectors INT UNSIGNED NOT NULL,
    events_id INT UNSIGNED NOT NULL,
    deleted TINYINT NOT NULL DEFAULT 0,
    FOREIGN KEY (events_id) REFERENCES events(id_events) ON DELETE CASCADE ON UPDATE CASCADE
);
-- ##########################################

-- ##########################################
-- Criação da tabela ingressos
CREATE TABLE tickets (
    id_tickets INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    code_tickets VARCHAR(6) NOT NULL UNIQUE,
    status_tickets ENUM("available", "validated", "canceled"),
    events_id INT UNSIGNED NOT NULL,
    sectors_id INT UNSIGNED NOT NULL,
    clients_id INT UNSIGNED NOT NULL,
    users_id INT UNSIGNED NOT NULL,
    validator_id INT UNSIGNED DEFAULT NULL,
    deleted TINYINT NOT NULL DEFAULT 0,
    FOREIGN KEY (events_id) REFERENCES events(id_events) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (sectors_id) REFERENCES sectors(id_sectors) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (clients_id) REFERENCES clients(id_clients) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (users_id) REFERENCES users(id_users) ON DELETE NO ACTION ON UPDATE NO ACTION,
    FOREIGN KEY (validator_id) REFERENCES users(id_users) ON DELETE NO ACTION ON UPDATE NO ACTION
);
-- ##########################################


-- ##########################################
-- INSERTS PARA CLIENTS
-- ##########################################
INSERT INTO CLIENTS 
(name_clients, cpf_clients, email_clients) 
VALUES
('Ana Beatriz Costa', '12345678901', 'ana.costa@email.com'),
('Bruno Dias', '23456789012', 'bruno.dias@email.com'),
('Carla Moreira', '34567890123', 'carla.moreira@email.com'),
('Daniel Faria', '45678901234', 'daniel.faria@email.com'),
('Elisa Fernandes', '56789012345', 'elisa.fernandes@email.com'),
('Fábio Guedes', '67890123456', 'fabio.guedes@email.com'),
('Gabriela Lima', '78901234567', 'gabriela.lima@email.com'),
('Hugo Nogueira', '89012345678', 'hugo.nogueira@email.com'),
('Isabela Pires', '90123456789', 'isabela.pires@email.com'),
('Juliano Tavares', '01234567890', 'juliano.tavares@email.com');

-- ##########################################
-- INSERTS PARA EVENTS
-- ##########################################
INSERT INTO events 
(name_events, date_events, start_events, end_events, capacity_events) 
VALUES
('Rock in Rio 2026', '2026-09-15', '14:00:00', '02:00:00', 100000),
('Summit de IA 2026', '2026-10-20', '09:00:00', '18:00:00', 1200),
('Final da Copa 2026', '2026-07-19', '16:00:00', '18:00:00', 75000),
('O Fantasma da Ópera', '2026-11-05', '20:00:00', '22:30:00', 1300),
('Festival Gastronômico Sabor SP', '2026-08-01', '12:00:00', '22:00:00', 5000);

-- ##########################################
-- INSERTS PARA SECTORS
-- (Depende de 'events')
-- ##########################################
INSERT INTO sectors 
(name_sectors, capacity_sectors, events_id) 
VALUES
-- Evento 1: Rock in Rio
('Pista - Rock in Rio', 80000, 1),
('VIP - Rock in Rio', 2000, 1),
-- Evento 2: Summit de IA
('Auditório Principal - Summit IA', 1000, 2),
('Workshop A - Summit IA', 100, 2),
('Workshop B - Summit IA', 100, 2),
-- Evento 3: Final da Copa
('Arquibancada Sul - Final Copa', 30000, 3),
('Arquibancada Norte - Final Copa', 30000, 3),
('Cadeira Cativa - Final Copa', 15000, 3),
-- Evento 4: O Fantasma da Ópera
('Plateia - Fantasma', 800, 4),
('Mezanino - Fantasma', 400, 4),
('Camarote - Fantasma', 100, 4),
-- Evento 5: Festival Gastronômico
('Área Geral - Sabor SP', 5000, 5);

-- ##########################################
INSERT INTO CLIENTS (name_clients, cpf_clients, email_clients) VALUES
('Marcos Azevedo',        '30000000001', 'marcos.azevedo@email.com'),
('Patricia Campos',       '30000000002', 'patricia.campos@email.com'),
('Roberto Gonçalves',     '30000000003', 'roberto.goncalves@email.com'),
('Simone Rodrigues',      '30000000004', 'simone.rodrigues@email.com'),
('Thiago Carvalho',       '30000000005', 'thiago.carvalho@email.com'),
('Valeska Pereira',       '30000000006', 'valeska.pereira@email.com'),
('Wilson Fernandes',      '30000000007', 'wilson.fernandes@email.com'),
('Xandra Motta',          '30000000008', 'xandra.motta@email.com'),
('Yuri Santana',          '30000000009', 'yuri.santana@email.com'),
('Zoraia Ribeiro',        '30000000010', 'zoraia.ribeiro@email.com'),
('Alberto Cunha',         '30000000011', 'alberto.cunha@email.com'),
('Breno Furtado',         '30000000012', 'breno.furtado@email.com'),
('Cecilia Barbosa',       '30000000013', 'cecilia.barbosa@email.com'),
('Diego Nascimento',      '30000000014', 'diego.nascimento@email.com'),
('Evelyn Monteiro',       '30000000015', 'evelyn.monteiro@email.com'),
('Felipe Tavares',        '30000000016', 'felipe.tavares@email.com'),
('Gabrielle Rocha',       '30000000017', 'gabrielle.rocha@email.com'),
('Hector Lima',           '30000000018', 'hector.lima@email.com'),
('Ines Moura',            '30000000019', 'ines.moura@email.com'),
('Joao Vitor',            '30000000020', 'joao.vitor@email.com'),
('Karine Duarte',         '30000000021', 'karine.duarte@email.com'),
('Leonardo Castro',       '30000000022', 'leonardo.castro@email.com'),
('Marina Barbosa',        '30000000023', 'marina.barbosa@email.com'),
('Nicolas Freitas',       '30000000024', 'nicolas.freitas@email.com'),
('Olga Pereira',          '30000000025', 'olga.pereira@email.com'),
('Pedro Henrique',        '30000000026', 'pedro.henrique@email.com'),
('Quadro Silva',          '30000000027', 'quadro.silva@email.com'),
('Rute Matos',            '30000000028', 'rute.matos@email.com'),
('Sergio Lobo',           '30000000029', 'sergio.lobo@email.com'),
('Tatiana Gomes',         '30000000030', 'tatiana.gomes@email.com'),
('Ugo Ribeiro',           '30000000031', 'ugo.ribeiro@email.com'),
('Vitoria Santos',        '30000000032', 'vitoria.santos@email.com'),
('Wellington Pinto',      '30000000033', 'wellington.pinto@email.com'),
('Xiana Lopes',           '30000000034', 'xiana.lopes@email.com'),
('Yago Ferreira',         '30000000035', 'yago.ferreira@email.com'),
('Zara Almeida',          '30000000036', 'zara.almeida@email.com'),
('Anderson Barbosa',      '30000000037', 'anderson.barbosa@email.com'),
('Bianca Ribeiro',        '30000000038', 'bianca.ribeiro@email.com'),
('Caua Soares',           '30000000039', 'caua.soares@email.com'),
('Daniela Marques',       '30000000040', 'daniela.marques@email.com')
;

INSERT INTO tickets (code_tickets, status_tickets, events_id, sectors_id, clients_id, users_id, validator_id) VALUES
('RIR101','validated', 1, 1, 1, 6, 3),
('RIR102','validated', 1, 1, 2, 7, 3),
('RIR103','validated', 1, 1, 3, 8, 3),
('RIR104','validated', 1, 1, 4, 9, 3),
('RIR105','available', 1, 1, 5, 10, NULL),
('RIR106','canceled', 1, 1, 6, 11, NULL),
('RIR107','available', 1, 2, 7, 12, NULL),
('RIR108','available', 1, 2, 8, 13, NULL),
('RIR109','validated', 1, 2, 9, 14, 4),
('RIR110','available', 1, 2, 10, 15, NULL),
('RIR111','available', 1, 2, 11, 16, NULL),
('RIR112','available', 1, 1, 12, 17, NULL),
('RIR113','validated', 1, 1, 13, 18, 5),
('RIR114','available', 1, 1, 14, 19, NULL),
('RIR115','available', 1, 2, 15, 20, NULL),
('RIR116','available', 1, 2, 16, 21, NULL),
('RIR117','validated', 1, 2, 17, 22, 12),
('RIR118','available', 1, 1, 18, 23, NULL),
('RIR119','canceled', 1, 1, 19, 24, NULL),
('RIR120','available', 1, 2, 20, 25, NULL),
('RIR121','available', 1, 1, 21, 6, NULL),
('RIR122','validated', 1, 1, 22, 7, 15),
('RIR123','available', 1, 2, 23, 8, NULL),
('RIR124','available', 1, 2, 24, 9, NULL),
('RIR125','validated', 1, 1, 25, 10, 18),
('RIR126','available', 1, 1, 26, 11, NULL),
('RIR127','available', 1, 2, 27, 12, NULL),
('RIR128','available', 1, 2, 28, 13, NULL),
('RIR129','validated', 1, 1, 29, 14, 22),
('RIR130','available', 1, 1, 30, 15, NULL),
('RIR131','available', 1, 2, 31, 16, NULL),
('RIR132','canceled', 1, 2, 32, 17, NULL),
('RIR133','available', 1, 1, 33, 18, NULL),
('RIR134','validated', 1, 1, 34, 19, 25),
('RIR135','available', 1, 2, 35, 20, NULL),
('RIR136','available', 1, 2, 36, 21, NULL),
('RIR137','available', 1, 1, 37, 22, NULL),
('RIR138','validated', 1, 1, 38, 23, 29),
('RIR139','available', 1, 2, 39, 24, NULL),
('RIR140','available', 1, 2, 40, 25, NULL),
('RIR141','available', 1, 1, 41, 6, NULL),
('RIR142','validated', 1, 2, 42, 7, 31),
('RIR143','available', 1, 2, 43, 8, NULL),
('RIR144','available', 1, 1, 44, 9, NULL),
('RIR145','available', 1, 1, 45, 10, NULL),
('RIR146','canceled', 1, 2, 46, 11, NULL),
('RIR147','available', 1, 2, 47, 12, NULL),
('RIR148','validated', 1, 1, 48, 13, 35),
('RIR149','available', 1, 1, 49, 14, NULL),
('RIR150','available', 1, 2, 50, 15, NULL)
;

-- Evento 2 (Summit de IA 2026) -> codes IA1001..IA1050, sectors 3/4/5
INSERT INTO tickets (code_tickets, status_tickets, events_id, sectors_id, clients_id, users_id, validator_id) VALUES
('IA1001','validated', 2, 3, 1, 6, 40),
('IA1002','validated', 2, 3, 2, 7, 40),
('IA1003','validated', 2, 3, 3, 8, 40),
('IA1004','available', 2, 3, 4, 9, NULL),
('IA1005','available', 2, 4, 5, 10, NULL),
('IA1006','canceled', 2, 4, 6, 11, NULL),
('IA1007','available', 2, 5, 7, 12, NULL),
('IA1008','validated', 2, 5, 8, 13, 42),
('IA1009','available', 2, 3, 9, 14, NULL),
('IA1010','available', 2, 3, 10, 15, NULL),
('IA1011','available', 2, 4, 11, 16, NULL),
('IA1012','available', 2, 4, 12, 17, NULL),
('IA1013','validated', 2, 5, 13, 18, 46),
('IA1014','available', 2, 3, 14, 19, NULL),
('IA1015','available', 2, 5, 15, 20, NULL),
('IA1016','available', 2, 3, 16, 21, NULL),
('IA1017','validated', 2, 4, 17, 22, 3),
('IA1018','available', 2, 4, 18, 23, NULL),
('IA1019','canceled', 2, 5, 19, 24, NULL),
('IA1020','available', 2, 3, 20, 25, NULL),
('IA1021','available', 2, 3, 21, 6, NULL),
('IA1022','validated', 2, 4, 22, 7, 4),
('IA1023','available', 2, 5, 23, 8, NULL),
('IA1024','available', 2, 3, 24, 9, NULL),
('IA1025','validated', 2, 4, 25, 10, 5),
('IA1026','available', 2, 5, 26, 11, NULL),
('IA1027','available', 2, 3, 27, 12, NULL),
('IA1028','available', 2, 4, 28, 13, NULL),
('IA1029','validated', 2, 5, 29, 14, 12),
('IA1030','available', 2, 3, 30, 15, NULL),
('IA1031','available', 2, 3, 31, 16, NULL),
('IA1032','canceled', 2, 4, 32, 17, NULL),
('IA1033','available', 2, 5, 33, 18, NULL),
('IA1034','validated', 2, 3, 34, 19, 15),
('IA1035','available', 2, 4, 35, 20, NULL),
('IA1036','available', 2, 5, 36, 21, NULL),
('IA1037','available', 2, 3, 37, 22, NULL),
('IA1038','validated', 2, 4, 38, 23, 18),
('IA1039','available', 2, 5, 39, 24, NULL),
('IA1040','available', 2, 3, 40, 25, NULL),
('IA1041','available', 2, 4, 41, 6, NULL),
('IA1042','validated', 2, 5, 42, 7, 22),
('IA1043','available', 2, 3, 43, 8, NULL),
('IA1044','available', 2, 4, 44, 9, NULL),
('IA1045','available', 2, 5, 45, 10, NULL),
('IA1046','canceled', 2, 3, 46, 11, NULL),
('IA1047','available', 2, 4, 47, 12, NULL),
('IA1048','validated', 2, 5, 48, 13, 25),
('IA1049','available', 2, 3, 49, 14, NULL),
('IA1050','available', 2, 4, 50, 15, NULL)
;

-- Evento 3 (Final da Copa 2026) -> codes FCP101..FCP150, sectors 6/7/8
INSERT INTO tickets (code_tickets, status_tickets, events_id, sectors_id, clients_id, users_id, validator_id) VALUES
('FCP101','available', 3, 6, 1, 6, NULL),
('FCP102','available', 3, 6, 2, 7, NULL),
('FCP103','validated', 3, 6, 3, 8, 29),
('FCP104','available', 3, 6, 4, 9, NULL),
('FCP105','available', 3, 7, 5, 10, NULL),
('FCP106','canceled', 3, 7, 6, 11, NULL),
('FCP107','available', 3, 8, 7, 12, NULL),
('FCP108','available', 3, 6, 8, 13, NULL),
('FCP109','validated', 3, 7, 9, 14, 31),
('FCP110','available', 3, 8, 10, 15, NULL),
('FCP111','available', 3, 6, 11, 16, NULL),
('FCP112','available', 3, 6, 12, 17, NULL),
('FCP113','validated', 3, 7, 13, 18, 35),
('FCP114','available', 3, 8, 14, 19, NULL),
('FCP115','available', 3, 6, 15, 20, NULL),
('FCP116','available', 3, 7, 16, 21, NULL),
('FCP117','validated', 3, 8, 17, 22, 40),
('FCP118','available', 3, 6, 18, 23, NULL),
('FCP119','canceled', 3, 7, 19, 24, NULL),
('FCP120','available', 3, 8, 20, 25, NULL),
('FCP121','available', 3, 6, 21, 6, NULL),
('FCP122','validated', 3, 7, 22, 7, 42),
('FCP123','available', 3, 8, 23, 8, NULL),
('FCP124','available', 3, 6, 24, 9, NULL),
('FCP125','validated', 3, 7, 25, 10, 46),
('FCP126','available', 3, 8, 26, 11, NULL),
('FCP127','available', 3, 6, 27, 12, NULL),
('FCP128','available', 3, 7, 28, 13, NULL),
('FCP129','validated', 3, 8, 29, 14, 3),
('FCP130','available', 3, 6, 30, 15, NULL),
('FCP131','available', 3, 7, 31, 16, NULL),
('FCP132','canceled', 3, 8, 32, 17, NULL),
('FCP133','available', 3, 6, 33, 18, NULL),
('FCP134','validated', 3, 7, 34, 19, 4),
('FCP135','available', 3, 8, 35, 20, NULL),
('FCP136','available', 3, 6, 36, 21, NULL),
('FCP137','available', 3, 7, 37, 22, NULL),
('FCP138','validated', 3, 8, 38, 23, 5),
('FCP139','available', 3, 6, 39, 24, NULL),
('FCP140','available', 3, 7, 40, 25, NULL),
('FCP141','available', 3, 8, 41, 6, NULL),
('FCP142','validated', 3, 6, 42, 7, 12),
('FCP143','available', 3, 7, 43, 8, NULL),
('FCP144','available', 3, 8, 44, 9, NULL),
('FCP145','available', 3, 6, 45, 10, NULL),
('FCP146','canceled', 3, 7, 46, 11, NULL),
('FCP147','available', 3, 8, 47, 12, NULL),
('FCP148','validated', 3, 6, 48, 13, 15),
('FCP149','available', 3, 7, 49, 14, NULL),
('FCP150','available', 3, 8, 50, 15, NULL)
;

-- Evento 4 (O Fantasma da Ópera) -> codes FTO101..FTO150, sectors 9/10/11
INSERT INTO tickets (code_tickets, status_tickets, events_id, sectors_id, clients_id, users_id, validator_id) VALUES
('FTO101','available', 4, 9, 1, 6, NULL),
('FTO102','available', 4, 9, 2, 7, NULL),
('FTO103','validated', 4, 9, 3, 8, 18),
('FTO104','available', 4, 10, 4, 9, NULL),
('FTO105','available', 4, 10, 5, 10, NULL),
('FTO106','canceled', 4, 11, 6, 11, NULL),
('FTO107','available', 4, 9, 7, 12, NULL),
('FTO108','available', 4, 10, 8, 13, NULL),
('FTO109','validated', 4, 11, 9, 14, 22),
('FTO110','available', 4, 9, 10, 15, NULL),
('FTO111','available', 4, 10, 11, 16, NULL),
('FTO112','available', 4, 11, 12, 17, NULL),
('FTO113','validated', 4, 9, 13, 18, 25),
('FTO114','available', 4, 10, 14, 19, NULL),
('FTO115','available', 4, 11, 15, 20, NULL),
('FTO116','available', 4, 9, 16, 21, NULL),
('FTO117','validated', 4, 10, 17, 22, 29),
('FTO118','available', 4, 11, 18, 23, NULL),
('FTO119','canceled', 4, 9, 19, 24, NULL),
('FTO120','available', 4, 10, 20, 25, NULL),
('FTO121','available', 4, 11, 21, 6, NULL),
('FTO122','validated', 4, 9, 22, 7, 31),
('FTO123','available', 4, 10, 23, 8, NULL),
('FTO124','available', 4, 11, 24, 9, NULL),
('FTO125','validated', 4, 9, 25, 10, 35),
('FTO126','available', 4, 10, 26, 11, NULL),
('FTO127','available', 4, 11, 27, 12, NULL),
('FTO128','available', 4, 9, 28, 13, NULL),
('FTO129','validated', 4, 10, 29, 14, 40),
('FTO130','available', 4, 11, 30, 15, NULL),
('FTO131','available', 4, 9, 31, 16, NULL),
('FTO132','canceled', 4, 10, 32, 17, NULL),
('FTO133','available', 4, 11, 33, 18, NULL),
('FTO134','validated', 4, 9, 34, 19, 42),
('FTO135','available', 4, 10, 35, 20, NULL),
('FTO136','available', 4, 11, 36, 21, NULL),
('FTO137','available', 4, 9, 37, 22, NULL),
('FTO138','validated', 4, 10, 38, 23, 46),
('FTO139','available', 4, 11, 39, 24, NULL),
('FTO140','available', 4, 9, 40, 25, NULL),
('FTO141','available', 4, 10, 41, 6, NULL),
('FTO142','validated', 4, 11, 42, 7, 3),
('FTO143','available', 4, 9, 43, 8, NULL),
('FTO144','available', 4, 10, 44, 9, NULL),
('FTO145','available', 4, 11, 45, 10, NULL),
('FTO146','canceled', 4, 9, 46, 11, NULL),
('FTO147','available', 4, 10, 47, 12, NULL),
('FTO148','validated', 4, 11, 48, 13, 4),
('FTO149','available', 4, 9, 49, 14, NULL),
('FTO150','available', 4, 10, 50, 15, NULL)
;

-- Evento 5 (Festival Gastronômico Sabor SP) -> codes SSB101..SSB150, sector 12 (only)
INSERT INTO tickets (code_tickets, status_tickets, events_id, sectors_id, clients_id, users_id, validator_id) VALUES
('SSB101','available', 5, 12, 1, 6, NULL),
('SSB102','available', 5, 12, 2, 7, NULL),
('SSB103','validated', 5, 12, 3, 8, 5),
('SSB104','available', 5, 12, 4, 9, NULL),
('SSB105','available', 5, 12, 5, 10, NULL),
('SSB106','canceled', 5, 12, 6, 11, NULL),
('SSB107','available', 5, 12, 7, 12, NULL),
('SSB108','available', 5, 12, 8, 13, NULL),
('SSB109','validated', 5, 12, 9, 14, 12),
('SSB110','available', 5, 12, 10, 15, NULL),
('SSB111','available', 5, 12, 11, 16, NULL),
('SSB112','available', 5, 12, 12, 17, NULL),
('SSB113','validated', 5, 12, 13, 18, 15),
('SSB114','available', 5, 12, 14, 19, NULL),
('SSB115','available', 5, 12, 15, 20, NULL),
('SSB116','available', 5, 12, 16, 21, NULL),
('SSB117','validated', 5, 12, 17, 22, 18),
('SSB118','available', 5, 12, 18, 23, NULL),
('SSB119','canceled', 5, 12, 19, 24, NULL),
('SSB120','available', 5, 12, 20, 25, NULL),
('SSB121','available', 5, 12, 21, 6, NULL),
('SSB122','validated', 5, 12, 22, 7, 22),
('SSB123','available', 5, 12, 23, 8, NULL),
('SSB124','available', 5, 12, 24, 9, NULL),
('SSB125','validated', 5, 12, 25, 10, 25),
('SSB126','available', 5, 12, 26, 11, NULL),
('SSB127','available', 5, 12, 27, 12, NULL),
('SSB128','available', 5, 12, 28, 13, NULL),
('SSB129','validated', 5, 12, 29, 14, 29),
('SSB130','available', 5, 12, 30, 15, NULL),
('SSB131','available', 5, 12, 31, 16, NULL),
('SSB132','canceled', 5, 12, 32, 17, NULL),
('SSB133','available', 5, 12, 33, 18, NULL),
('SSB134','validated', 5, 12, 34, 19, 31),
('SSB135','available', 5, 12, 35, 20, NULL),
('SSB136','available', 5, 12, 36, 21, NULL),
('SSB137','available', 5, 12, 37, 22, NULL),
('SSB138','validated', 5, 12, 38, 23, 35),
('SSB139','available', 5, 12, 39, 24, NULL),
('SSB140','available', 5, 12, 40, 25, NULL),
('SSB141','available', 5, 12, 41, 6, NULL),
('SSB142','validated', 5, 12, 42, 7, 40),
('SSB143','available', 5, 12, 43, 8, NULL),
('SSB144','available', 5, 12, 44, 9, NULL),
('SSB145','available', 5, 12, 45, 10, NULL),
('SSB146','canceled', 5, 12, 46, 11, NULL),
('SSB147','available', 5, 12, 47, 12, NULL),
('SSB148','validated', 5, 12, 48, 13, 42),
('SSB149','available', 5, 12, 49, 14, NULL),
('SSB150','available', 5, 12, 50, 15, NULL)
;