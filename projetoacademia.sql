-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           8.0.43 - MySQL Community Server - GPL
-- OS do Servidor:               Win64
-- HeidiSQL Versão:              12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para projetoacademia
DROP DATABASE IF EXISTS `projetoacademia`;
CREATE DATABASE IF NOT EXISTS `projetoacademia` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `projetoacademia`;

-- Copiando estrutura para tabela projetoacademia.academia
DROP TABLE IF EXISTS `academia`;
CREATE TABLE IF NOT EXISTS `academia` (
  `codAcademia` int NOT NULL AUTO_INCREMENT,
  `nomeAcademia` varchar(150) DEFAULT NULL,
  `cnpj` varchar(14) DEFAULT NULL,
  `endereco` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `diaFuncionamento` varchar(50) DEFAULT NULL,
  `horarioFuncionamento` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`codAcademia`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.academia: ~8 rows (aproximadamente)
INSERT INTO `academia` (`codAcademia`, `nomeAcademia`, `cnpj`, `endereco`, `email`, `telefone`, `diaFuncionamento`, `horarioFuncionamento`) VALUES
	(1, 'SmartFit Unidade Centro - São Paulo', '11222333000110', 'Rua João Pinheiro 120', 'centrosp@smartfit.com', '35999880001', 'segunda à sábado', '06:00-23:00'),
	(2, 'SmartFit Unidade Iguatemi - São Paulo', '11222333000111', 'Av. Mário Barbosa 450', 'iguatemisp@smartfit.com', '35999880002', 'segunda à segunda', '06:00-23:00'),
	(3, 'SmartFit Unidade Avenida Paulista - São Paulo', '11222333000122', 'Av. Paulista 255', 'avpaulistasp@smartfit.com', '35999882342', 'segunda à segunda', '05:00-23:00'),
	(4, 'SmartFit Unidade Centro - Poços de Caldas', '11222333670111', 'Rua Oswald Cruz 1479', 'centropc@smartfit.com', '35999887654', 'segunda à sábado', '07:00-22:00'),
	(5, 'SmartFit Unidade Centro - Pouso Alegre', '11222333670333', 'Rua Apavaneli Luz 123', 'centropa@smartfit.com', '35999881764', 'segunda à segunda', '06:00-22:00'),
	(6, 'SmartFit Unidade Pampulha - Belo Horizonte', '11222333670145', 'Av. Praça da Pampulha 543', 'pampulhabh@smartfit.com', '35999887622', 'segunda à sexta', '07:00-23:00'),
	(8, 'Smart Fit Elói Mendes', '37110-000', 'Rua Paraná 220', 'smartfit.eloi@gmail.com', '(35)32642400', 'Terça à Sábado', '5:00 à 17:00'),
	(10, 'Smart Fit Caldas', '8750820745', 'Rua Duque de Caxias 432', 'smartcaldas@gmail.com', '567035-06', '12/09/2026', '12:00');

-- Copiando estrutura para tabela projetoacademia.aluno
DROP TABLE IF EXISTS `aluno`;
CREATE TABLE IF NOT EXISTS `aluno` (
  `codAluno` int NOT NULL AUTO_INCREMENT,
  `nomeAluno` varchar(150) DEFAULT NULL,
  `cpf` varchar(11) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `dataNascimento` date DEFAULT NULL,
  `dataCadastro` date DEFAULT NULL,
  PRIMARY KEY (`codAluno`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.aluno: ~21 rows (aproximadamente)
INSERT INTO `aluno` (`codAluno`, `nomeAluno`, `cpf`, `email`, `telefone`, `dataNascimento`, `dataCadastro`) VALUES
	(1, 'Ana Paula Rodrigues', '22222222201', 'ana.rodrigues@email.com', '35991111001', '1998-03-10', '2025-02-01'),
	(2, 'Carlos Eduardo Mendes', '22222222202', 'carlos.mendes@email.com', '35991111002', '1995-07-21', '2025-02-01'),
	(3, 'Fernanda Alves Souza', '22222222203', 'fernanda.souza@email.com', '35991111003', '2000-05-14', '2025-02-02'),
	(4, 'João Pedro Ribeiro', '22222222204', 'joao.ribeiro@email.com', '35991111004', '1997-01-11', '2025-02-02'),
	(5, 'Mariana Costa', '22222222205', 'mariana.costa@email.com', '35991111005', '1999-09-09', '2025-02-03'),
	(6, 'Pedro Henrique Silva', '22222222206', 'pedro.silva@email.com', '35991111006', '1996-02-19', '2025-02-03'),
	(7, 'Bruna Oliveira', '22222222207', 'bruna.oliveira@email.com', '35991111007', '2001-12-05', '2025-02-04'),
	(8, 'Ricardo Gomes', '22222222208', 'ricardo.gomes@email.com', '35991111008', '1994-06-30', '2025-02-04'),
	(9, 'Juliana Fernandes', '22222222209', 'juliana.fernandes@email.com', '35991111009', '1998-11-22', '2025-02-05'),
	(10, 'Matheus Carvalho', '22222222210', 'matheus.carvalho@email.com', '35991111010', '1997-04-15', '2025-02-05'),
	(11, 'Larissa Martins', '22222222211', 'larissa.martins@email.com', '35991111011', '2000-07-08', '2025-02-06'),
	(12, 'Gabriel Nogueira', '22222222212', 'gabriel.nogueira@email.com', '35991111012', '1999-10-13', '2025-02-06'),
	(13, 'Amanda Barbosa', '22222222213', 'amanda.barbosa@email.com', '35991111013', '1996-08-03', '2025-02-07'),
	(14, 'Thiago Batista', '22222222214', 'thiago.batista@email.com', '35991111014', '1995-12-18', '2025-02-07'),
	(15, 'Camila Freitas', '22222222215', 'camila.freitas@email.com', '35991111015', '1998-04-28', '2025-02-08'),
	(16, 'Lucas Araújo', '22222222216', 'lucas.araujo@email.com', '35991111016', '2001-01-17', '2025-02-08'),
	(17, 'Rafaela Peixoto', '22222222217', 'rafaela.peixoto@email.com', '35991111017', '1997-03-02', '2025-02-09'),
	(18, 'Daniel Lopes', '22222222218', 'daniel.lopes@email.com', '35991111018', '1994-09-19', '2025-02-09'),
	(19, 'Isabela Duarte', '22222222219', 'isabela.duarte@email.com', '35991111019', '2000-11-11', '2025-02-10'),
	(20, 'Bruno Pacheco', '22222222220', 'bruno.pacheco@email.com', '35991111020', '1996-05-07', '2025-02-10'),
	(24, 'Alfredo Donizete Rodrigues', '234567890', 'alfredo.donizete@gmail.com', '(35)997197167', NULL, NULL);

-- Copiando estrutura para tabela projetoacademia.aluno_agenda
DROP TABLE IF EXISTS `aluno_agenda`;
CREATE TABLE IF NOT EXISTS `aluno_agenda` (
  `codAlunoAgenda` int NOT NULL AUTO_INCREMENT,
  `presenca` varchar(20) DEFAULT NULL,
  `codAluno` int NOT NULL,
  `codAulaColetiva` int NOT NULL,
  PRIMARY KEY (`codAlunoAgenda`) USING BTREE,
  KEY `FK_aluno_agenda_aluno` (`codAluno`),
  KEY `FK_aluno_agenda_aula_coletiva` (`codAulaColetiva`),
  CONSTRAINT `FK_aluno_agenda_aluno` FOREIGN KEY (`codAluno`) REFERENCES `aluno` (`codAluno`),
  CONSTRAINT `FK_aluno_agenda_aula_coletiva` FOREIGN KEY (`codAulaColetiva`) REFERENCES `aula_coletiva` (`codAula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.aluno_agenda: ~1 rows (aproximadamente)
INSERT INTO `aluno_agenda` (`codAlunoAgenda`, `presenca`, `codAluno`, `codAulaColetiva`) VALUES
	(1, '', 13, 4);

-- Copiando estrutura para tabela projetoacademia.aula_coletiva
DROP TABLE IF EXISTS `aula_coletiva`;
CREATE TABLE IF NOT EXISTS `aula_coletiva` (
  `codAula` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `diaSemana` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `hora` varchar(50) DEFAULT NULL,
  `capacidade` int DEFAULT NULL,
  `codAcademia` int DEFAULT NULL,
  PRIMARY KEY (`codAula`),
  KEY `codAcademia` (`codAcademia`),
  CONSTRAINT `aula_coletiva_ibfk_1` FOREIGN KEY (`codAcademia`) REFERENCES `academia` (`codAcademia`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.aula_coletiva: ~6 rows (aproximadamente)
INSERT INTO `aula_coletiva` (`codAula`, `nome`, `descricao`, `diaSemana`, `hora`, `capacidade`, `codAcademia`) VALUES
	(1, 'Spinning', 'Aula de bike intensa', 'segunda', '16:30:00', 25, 1),
	(2, 'Cross Training', 'Treino funcional', 'terça', '07:00:00', 20, 1),
	(3, 'Yoga', 'Alongamento e relaxamento', 'terça', '09:30:00', 20, 1),
	(4, 'Pilates', 'Fortalecimento e postura', 'quarta', '15:30:00', 15, 1),
	(5, 'Zumba', 'Aula de dança fitness', 'sexta', '19:00:00', 30, 2),
	(6, 'Jump', 'Aula em mini trampolim', 'quinta', '20:00:00', 20, 2);

-- Copiando estrutura para tabela projetoacademia.avaliacao_fisica
DROP TABLE IF EXISTS `avaliacao_fisica`;
CREATE TABLE IF NOT EXISTS `avaliacao_fisica` (
  `codAvaliacao` int NOT NULL AUTO_INCREMENT,
  `peso` decimal(6,2) DEFAULT NULL,
  `altura` decimal(4,2) DEFAULT NULL,
  `percentualGordura` decimal(5,2) DEFAULT NULL,
  `imc` decimal(5,2) DEFAULT NULL,
  `dataAvaliacao` date DEFAULT NULL,
  `codAluno` int DEFAULT NULL,
  PRIMARY KEY (`codAvaliacao`),
  KEY `codAluno` (`codAluno`),
  CONSTRAINT `avaliacao_fisica_ibfk_1` FOREIGN KEY (`codAluno`) REFERENCES `aluno` (`codAluno`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.avaliacao_fisica: ~4 rows (aproximadamente)
INSERT INTO `avaliacao_fisica` (`codAvaliacao`, `peso`, `altura`, `percentualGordura`, `imc`, `dataAvaliacao`, `codAluno`) VALUES
	(1, 72.00, 1.70, 18.00, 24.90, '2025-02-01', 1),
	(2, 85.00, 1.78, 22.00, 26.80, '2025-02-01', 2),
	(3, 60.00, 1.65, 19.00, 22.00, '2025-02-02', 3),
	(4, 68.00, 1.72, 21.00, 23.00, '2025-02-02', 4);

-- Copiando estrutura para tabela projetoacademia.equipamento
DROP TABLE IF EXISTS `equipamento`;
CREATE TABLE IF NOT EXISTS `equipamento` (
  `codEquipamento` int NOT NULL AUTO_INCREMENT,
  `nomeEquipamento` varchar(150) DEFAULT NULL,
  `estadoConservacao` varchar(50) DEFAULT NULL,
  `dataAquisicao` date DEFAULT NULL,
  `codAcademia` int DEFAULT NULL,
  PRIMARY KEY (`codEquipamento`),
  KEY `codAcademia` (`codAcademia`),
  CONSTRAINT `equipamento_ibfk_1` FOREIGN KEY (`codAcademia`) REFERENCES `academia` (`codAcademia`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.equipamento: ~22 rows (aproximadamente)
INSERT INTO `equipamento` (`codEquipamento`, `nomeEquipamento`, `estadoConservacao`, `dataAquisicao`, `codAcademia`) VALUES
	(1, 'Esteira', 'ótimo', '2023-01-01', 1),
	(2, 'Bicicleta Ergométrica', 'ótimo', '2023-01-01', 1),
	(3, 'Elíptico', 'ótimo', '2023-01-01', 1),
	(4, 'Leg Press 45', 'ótimo', '2023-01-01', 1),
	(5, 'Cadeira Extensora', 'ótimo', '2023-01-01', 1),
	(6, 'Cadeira Flexora', 'ótimo', '2023-01-01', 1),
	(7, 'Supino Reto', 'ótimo', '2023-01-01', 1),
	(8, 'Supino Inclinado', 'ótimo', '2023-01-01', 1),
	(9, 'Cross Over', 'ótimo', '2023-01-01', 1),
	(10, 'Pulley Costas', 'ótimo', '2023-01-01', 1),
	(11, 'Barra Fixa', 'ótimo', '2023-01-01', 1),
	(12, 'Hack Machine', 'ótimo', '2023-01-01', 1),
	(13, 'Smith Machine', 'ótimo', '2023-01-01', 1),
	(14, 'Remada Baixa', 'ótimo', '2023-01-01', 1),
	(15, 'Abdominal Máquina', 'ótimo', '2023-01-01', 1),
	(16, 'Glúteo Máquina', 'ótimo', '2023-01-01', 1),
	(17, 'Panturrilha Máquina', 'ótimo', '2023-01-01', 1),
	(18, 'Banco Ajustável', 'ótimo', '2023-01-01', 1),
	(19, 'Halteres', 'ótimo', '2023-01-01', 1),
	(20, 'Kettlebell', 'ótimo', '2023-01-01', 1),
	(21, 'Step', 'ótimo', '2023-01-01', 1),
	(22, 'TRX', 'ótimo', '2023-01-01', 1);

-- Copiando estrutura para tabela projetoacademia.pagamento
DROP TABLE IF EXISTS `pagamento`;
CREATE TABLE IF NOT EXISTS `pagamento` (
  `codPagamento` int NOT NULL AUTO_INCREMENT,
  `dataInicio` date DEFAULT NULL,
  `valorTotal` decimal(10,2) DEFAULT NULL,
  `formaPagamento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '''cartão débito'', ''cartão crédito'', ''pix'', ''dinheiro'', ''cheque'', ''boleto''',
  `codAluno` int DEFAULT NULL,
  `codPlano` int DEFAULT NULL,
  PRIMARY KEY (`codPagamento`),
  KEY `codAluno` (`codAluno`),
  KEY `codPlano` (`codPlano`),
  CONSTRAINT `pagamento_ibfk_1` FOREIGN KEY (`codAluno`) REFERENCES `aluno` (`codAluno`),
  CONSTRAINT `pagamento_ibfk_2` FOREIGN KEY (`codPlano`) REFERENCES `plano` (`codPlano`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.pagamento: ~16 rows (aproximadamente)
INSERT INTO `pagamento` (`codPagamento`, `dataInicio`, `valorTotal`, `formaPagamento`, `codAluno`, `codPlano`) VALUES
	(1, '2025-02-01', 129.90, NULL, 1, 2),
	(2, '2025-02-01', 99.90, NULL, 2, 1),
	(3, '2025-02-02', 159.90, NULL, 3, 3),
	(4, '2025-02-02', 129.90, NULL, 4, 2),
	(5, '2025-02-03', 99.90, NULL, 5, 1),
	(12, '2026-07-01', 1000.00, 'Dinheiro', 20, 1),
	(13, '2026-07-01', 10.00, '', 1, 1),
	(16, '2026-08-18', 129.90, 'Cartão Débito', 16, 2),
	(17, '2026-08-19', 99.90, 'Cartão Débito', 17, 1),
	(18, '2026-08-04', 999.00, 'Cartão Débito', 14, 4),
	(19, '2026-08-07', 129.90, 'Cartão Crédito', 16, 2),
	(20, '2026-08-28', 159.90, 'Dinheiro', 17, 3),
	(21, '2026-08-03', 129.90, 'Boleto', 17, 2),
	(22, '2026-08-11', 129.90, 'Cartão Crédito', 2, 2),
	(23, '2026-08-04', 99.90, 'Cartão Débito', 15, 1),
	(24, '2026-08-11', 159.90, 'Pix', 4, 3);

-- Copiando estrutura para tabela projetoacademia.parcela_pagamento
DROP TABLE IF EXISTS `parcela_pagamento`;
CREATE TABLE IF NOT EXISTS `parcela_pagamento` (
  `codParcela` int NOT NULL AUTO_INCREMENT,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '''pendente'',''pago'',''atrasado''',
  `numeroParcela` int DEFAULT NULL,
  `dataPagamento` date DEFAULT NULL,
  `dataVencimento` date DEFAULT NULL,
  `valorParcela` decimal(10,2) DEFAULT NULL,
  `juros` decimal(10,2) DEFAULT NULL,
  `desconto` decimal(10,2) DEFAULT NULL,
  `codPagamento` int DEFAULT NULL,
  PRIMARY KEY (`codParcela`),
  KEY `codPagamento` (`codPagamento`),
  CONSTRAINT `parcela_pagamento_ibfk_1` FOREIGN KEY (`codPagamento`) REFERENCES `pagamento` (`codPagamento`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.parcela_pagamento: ~27 rows (aproximadamente)
INSERT INTO `parcela_pagamento` (`codParcela`, `status`, `numeroParcela`, `dataPagamento`, `dataVencimento`, `valorParcela`, `juros`, `desconto`, `codPagamento`) VALUES
	(1, 'pago', 1, '2025-02-09', '2025-02-10', 129.90, 0.00, 0.00, 1),
	(2, 'pago', 1, '2025-02-10', '2025-02-10', 99.90, 0.00, 0.00, 2),
	(3, 'pendente', 1, '0000-00-00', '2025-02-12', 159.90, 0.00, 0.00, 3),
	(4, 'pago', 1, '2025-02-11', '2025-02-12', 129.90, 0.00, 0.00, 4),
	(5, 'pendente', 1, '0000-00-00', '2025-02-13', 99.90, 0.00, 0.00, 5),
	(28, 'pendente', 1, NULL, '2026-08-17', 200.00, 0.00, 0.00, 12),
	(29, 'pendente', 2, NULL, '2026-09-17', 200.00, 0.00, 0.00, 12),
	(30, 'pendente', 3, NULL, '2026-10-17', 200.00, 0.00, 0.00, 12),
	(31, 'pendente', 4, NULL, '2026-11-17', 200.00, 0.00, 0.00, 12),
	(32, 'pendente', 5, NULL, '2026-12-17', 200.00, 0.00, 0.00, 12),
	(33, 'pago', 1, '2026-07-17', '2026-08-17', 10.00, 0.00, 0.00, 13),
	(40, 'pendente', 1, NULL, '2026-09-19', 43.30, 0.00, 0.00, 16),
	(41, 'pendente', 2, NULL, '2026-10-19', 43.30, 0.00, 0.00, 16),
	(42, 'pago', 3, '2026-08-19', '2026-11-19', 43.30, 0.00, 2.17, 16),
	(43, 'pendente', 1, NULL, '2026-09-19', 49.95, 0.00, 0.00, 17),
	(44, 'pago', 2, '2026-08-19', '2026-10-19', 49.95, 0.00, 2.50, 17),
	(45, 'pendente', 1, NULL, '2026-09-19', 333.00, 0.00, 0.00, 18),
	(46, 'pago', 2, '2026-08-19', '2026-10-19', 333.00, 0.00, 16.65, 18),
	(47, 'pendente', 3, NULL, '2026-11-19', 333.00, 0.00, 0.00, 18),
	(48, 'pago', 1, '2026-08-19', '2026-09-19', 53.30, 0.00, 2.67, 20),
	(49, 'pendente', 2, NULL, '2026-10-19', 53.30, 0.00, 0.00, 20),
	(50, 'pendente', 3, NULL, '2026-11-19', 53.30, 0.00, 0.00, 20),
	(51, 'pendente', 1, NULL, '2026-09-19', 64.95, 0.00, 0.00, 21),
	(52, 'pendente', 2, NULL, '2026-10-19', 64.95, 0.00, 0.00, 21),
	(53, 'pago', 1, '2026-08-19', '2026-09-19', 129.90, 10.00, 0.03, 22),
	(54, 'pendente', 1, NULL, '2026-09-19', 79.95, 0.00, 0.00, 24),
	(55, 'pendente', 2, NULL, '2026-10-19', 79.95, 0.00, 0.00, 24);

-- Copiando estrutura para tabela projetoacademia.personal
DROP TABLE IF EXISTS `personal`;
CREATE TABLE IF NOT EXISTS `personal` (
  `codPersonal` int NOT NULL AUTO_INCREMENT,
  `nomePersonal` varchar(150) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `cpf` varchar(11) DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `senha` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `dataNascimento` date DEFAULT NULL,
  `dataAdmissao` date DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `codAcademia` int DEFAULT NULL,
  PRIMARY KEY (`codPersonal`),
  KEY `codAcademia` (`codAcademia`),
  CONSTRAINT `personal_ibfk_1` FOREIGN KEY (`codAcademia`) REFERENCES `academia` (`codAcademia`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.personal: ~10 rows (aproximadamente)
INSERT INTO `personal` (`codPersonal`, `nomePersonal`, `telefone`, `cpf`, `email`, `senha`, `dataNascimento`, `dataAdmissao`, `salario`, `codAcademia`) VALUES
	(1, 'João Batista', '35998880001', '20000000001', 'joao@smartfit.com', '123', '1989-02-10', '2023-02-10', 3700.00, 1),
	(2, 'Eduardo Lima', '35998880002', '20000000002', 'eduardo@smartfit.com', '123', '1991-03-15', '2023-03-01', 3600.00, 1),
	(3, 'Patricia Moraes', '35998880003', '20000000003', 'patricia@smartfit.com', '123', '1994-07-20', '2023-01-20', 3900.00, 1),
	(4, 'Daniel Castro', '35998880004', '20000000004', 'daniel@smartfit.com', '123', '1987-11-05', '2022-11-10', 4100.00, 2),
	(5, 'Camila Duarte', '35998880005', '20000000005', 'camila@smartfit.com', '123', '1995-04-22', '2023-02-18', 3800.00, 2),
	(6, 'Rodrigo Nunes', '35998880006', '20000000006', 'rodrigo@smartfit.com', '123', '1990-06-30', '2023-03-12', 3650.00, 2),
	(7, 'Larissa Farias', '35998880007', '20000000007', 'larissa@smartfit.com', '123', '1996-01-17', '2023-01-05', 3550.00, 1),
	(8, 'Marcelo Teixeira', '35998880008', '20000000008', 'marcelo@smartfit.com', '123', '1988-12-09', '2022-10-22', 4200.00, 2),
	(9, 'Renata Carvalho', '35998880009', '20000000009', 'renata@smartfit.com', '123', '1993-09-14', '2023-04-01', 3750.00, 1),
	(10, 'Felipe Andrade', '35998880010', '20000000010', 'felipe@smartfit.com', '123', '1992-05-19', '2023-02-11', 3600.00, 2);

-- Copiando estrutura para tabela projetoacademia.plano
DROP TABLE IF EXISTS `plano`;
CREATE TABLE IF NOT EXISTS `plano` (
  `codPlano` int NOT NULL AUTO_INCREMENT,
  `nomePlano` varchar(150) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `duracaoMeses` int DEFAULT NULL,
  `codAcademia` int DEFAULT NULL,
  PRIMARY KEY (`codPlano`),
  KEY `codAcademia` (`codAcademia`),
  CONSTRAINT `plano_ibfk_1` FOREIGN KEY (`codAcademia`) REFERENCES `academia` (`codAcademia`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.plano: ~5 rows (aproximadamente)
INSERT INTO `plano` (`codPlano`, `nomePlano`, `descricao`, `valor`, `duracaoMeses`, `codAcademia`) VALUES
	(1, 'Smart Básico', 'Acesso musculação', 99.90, 1, 1),
	(2, 'Smart Premium', 'Musculação + aulas coletivas', 129.90, 1, 1),
	(3, 'Smart Black', 'Acesso total qualquer unidade', 159.90, 1, 4),
	(4, 'Plano Anual Básico', 'Plano anual musculação', 999.00, 12, 2),
	(5, 'Plano Anual Premium', 'Plano anual completo', 1299.00, 12, 2);

-- Copiando estrutura para tabela projetoacademia.recuperacao_senha
DROP TABLE IF EXISTS `recuperacao_senha`;
CREATE TABLE IF NOT EXISTS `recuperacao_senha` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `token` varchar(128) NOT NULL,
  `expira_em` timestamp NOT NULL,
  `usado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `fk_recuperacao_usuario` (`usuario_id`),
  KEY `idx_recuperacao_token_validade` (`token`,`usado`,`expira_em`),
  CONSTRAINT `fk_recuperacao_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.recuperacao_senha: ~8 rows (aproximadamente)
INSERT INTO `recuperacao_senha` (`id`, `usuario_id`, `token`, `expira_em`, `usado`) VALUES
	(7, 1, 'SXes77rvogYcuHkwbXSLk4dEQ5cobI-j_kZxpyhnVOw', '2026-10-20 03:46:32', 1),
	(8, 1, 'arm6p-WRh2vx3lFfDYWFnXZbiFkNE_3-oz-t1dnD5VE', '2026-10-20 03:48:31', 1),
	(9, 1, 'woJ-DdUCR96a3z2fzUR8CJ3vNoRA2uL0uP4URRdfzvs', '2026-10-20 03:49:04', 1),
	(10, 1, '7S-mQEEgVnxb72beMQ4FW7VWmjnK82_NRqrxG_8DF9Q', '2026-10-20 03:51:32', 1),
	(11, 1, 'NQOBvI-BFBCDSiVBlDbO-_sO_4OO2C3spBq-67oPUkQ', '2026-10-20 03:51:34', 1),
	(12, 1, 'aXaKat00zOhrnjd2tEgrWmlC5e5ETiS5-d0NVTXQZec', '2026-10-20 03:51:37', 1),
	(13, 1, 'DSoniOLrQalSCXaiCRmdAXi-Yh6htSvbp-RuZSwNo-E', '2026-10-20 03:53:13', 1),
	(14, 1, 'A4qJOCTvFefL07qhkCf03uHB3gZs2ZfR8lt8T-lOPB4', '2026-10-20 03:56:28', 1);

-- Copiando estrutura para tabela projetoacademia.treino
DROP TABLE IF EXISTS `treino`;
CREATE TABLE IF NOT EXISTS `treino` (
  `codTreino` int NOT NULL AUTO_INCREMENT,
  `nomeTreino` varchar(150) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `frequenciaSemanal` int DEFAULT NULL,
  `codAluno` int DEFAULT NULL,
  `codPersonal` int DEFAULT NULL,
  PRIMARY KEY (`codTreino`),
  KEY `codAluno` (`codAluno`),
  KEY `codPersonal` (`codPersonal`),
  CONSTRAINT `treino_ibfk_1` FOREIGN KEY (`codAluno`) REFERENCES `aluno` (`codAluno`),
  CONSTRAINT `treino_ibfk_2` FOREIGN KEY (`codPersonal`) REFERENCES `personal` (`codPersonal`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.treino: ~6 rows (aproximadamente)
INSERT INTO `treino` (`codTreino`, `nomeTreino`, `descricao`, `frequenciaSemanal`, `codAluno`, `codPersonal`) VALUES
	(1, 'Hipertrofia Iniciante', 'Treino para ganho de massa', 4, 1, 1),
	(2, 'Treino Emagrecimento', 'Treino para queima calórica', 5, 2, 2),
	(3, 'Treino Força', 'Treino força muscular', 3, 3, 3),
	(4, 'Treino Inferiores', 'Treino focado membros inferiores', 4, 4, 5),
	(5, 'Treino Funcional', 'Treino resistência', 3, 5, 6),
	(9, 'Projeto Verão', 'O brócolis é o segredo!', 7, 19, 10);

-- Copiando estrutura para tabela projetoacademia.treino_por_equipamento
DROP TABLE IF EXISTS `treino_por_equipamento`;
CREATE TABLE IF NOT EXISTS `treino_por_equipamento` (
  `codTreinoEquipamento` int NOT NULL AUTO_INCREMENT,
  `series` int DEFAULT NULL,
  `repeticoes` int DEFAULT NULL,
  `intervalo` int DEFAULT NULL,
  `carga` decimal(6,2) DEFAULT NULL,
  `codEquipamento` int DEFAULT NULL,
  `codTreino` int DEFAULT NULL,
  PRIMARY KEY (`codTreinoEquipamento`),
  KEY `codTreino` (`codTreino`),
  KEY `codEquipamento` (`codEquipamento`),
  CONSTRAINT `treino_por_equipamento_ibfk_1` FOREIGN KEY (`codTreino`) REFERENCES `treino` (`codTreino`),
  CONSTRAINT `treino_por_equipamento_ibfk_2` FOREIGN KEY (`codEquipamento`) REFERENCES `equipamento` (`codEquipamento`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.treino_por_equipamento: ~11 rows (aproximadamente)
INSERT INTO `treino_por_equipamento` (`codTreinoEquipamento`, `series`, `repeticoes`, `intervalo`, `carga`, `codEquipamento`, `codTreino`) VALUES
	(21, 4, 12, 60, 80.00, 4, 1),
	(22, 4, 12, 60, 40.00, 5, 1),
	(23, 4, 10, 60, 50.00, 7, 1),
	(24, 1, 20, 30, 0.00, 1, 2),
	(25, 1, 20, 30, 0.00, 2, 2),
	(26, 4, 8, 90, 60.00, 13, 3),
	(27, 4, 10, 60, 45.00, 10, 3),
	(28, 4, 12, 60, 40.00, 16, 4),
	(29, 4, 12, 60, 35.00, 6, 4),
	(30, 3, 15, 30, 0.00, 21, 5),
	(34, 10, 10, 1, 1000.00, 4, 9);

-- Copiando estrutura para tabela projetoacademia.usuario
DROP TABLE IF EXISTS `usuario`;
CREATE TABLE IF NOT EXISTS `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nomeusuario` varchar(255) NOT NULL,
  `senhahash` varchar(60) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nomeusuario` (`nomeusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela projetoacademia.usuario: ~2 rows (aproximadamente)
INSERT INTO `usuario` (`id`, `nomeusuario`, `senhahash`, `email`) VALUES
	(1, 'Lisie', '$2a$12$mpfLXnHLxMsboyGMfc4VK.2oe77FqbQik3TE9eQpI7FVzDFfkzTMe', 'mariany.pedreira@alunos.ifsuldeminas.edu.br'),
	(2, 'vinicius', '$2a$12$RsLgRhYNctdOEU4wuOQaYOFwPqaGuiWH5YhAWY2IQIj.h34WL9vfK', 'vinicius.ozawa@alunos.ifsuldeminas.edu.br');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
