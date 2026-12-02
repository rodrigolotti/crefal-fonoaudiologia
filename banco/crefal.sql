-- =========================================================
-- CREFAL Fonoaudiologia - Banco de dados do site
-- Importar no phpMyAdmin (XAMPP) ou colar na aba SQL
-- =========================================================

CREATE DATABASE IF NOT EXISTS crefal
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE crefal;

-- Tabela que guarda as mensagens enviadas pelo formulário de contato
CREATE TABLE IF NOT EXISTS contatos (
  id_contato  INT AUTO_INCREMENT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  email       VARCHAR(120) NOT NULL,
  telefone    VARCHAR(20),
  assunto     VARCHAR(100) NOT NULL,
  mensagem    TEXT         NOT NULL,
  data_envio  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);
