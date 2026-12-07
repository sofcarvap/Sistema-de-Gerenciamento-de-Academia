CREATE DATABASE IF NOT EXISTS projetoacademia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE projetoacademia;

CREATE TABLE IF NOT EXISTS usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nomeusuario VARCHAR(255) NOT NULL UNIQUE,
    senhahash VARCHAR(60) NOT NULL,
    email VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS recuperacao_senha (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    token VARCHAR(128) NOT NULL UNIQUE,
    expira_em TIMESTAMP NOT NULL,
    usado BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_recuperacao_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuario(id)
        ON DELETE CASCADE
);

CREATE INDEX idx_recuperacao_token_validade
    ON recuperacao_senha (token, usado, expira_em);
