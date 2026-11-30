USE tcar;

CREATE TABLE marcas (
	id INT NOT NULL AUTO_INCREMENT,
    nome_marca VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE inventario(
	id INT NOT NULL AUTO_INCREMENT,
    modelo VARCHAR(255) NOT NULL,
    transmissao VARCHAR(255) NOT NULL,
    combustivel VARCHAR(255) NOT NULL,
    marcas_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (marcas_id) REFERENCES marcas(id)     
);

CREATE TABLE clientes(
	id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    sobrenome VARCHAR(255) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO clientes (nome, sobrenome, endereco)
VALUES
	('Thiago', 'Reis','Rua 1'),
    ('Gabriela', 'Perez', 'Rua 2'),
    ('Geraldo', 'Oliva', 'Rua 3'),
    ('Rogerio', 'Assis', 'Rua 4'),
    ('Kauan', 'Xavier', 'Rua 5');

INSERT INTO marcas (nome_marca, origem)
VALUES
	('BMW', 'Alemanha'),
	('Fiat', 'Italia'),
	('Mercedes-Benz', 'Alemanha'),
	('Renault', 'Franca'),
	('Jaguar', 'Inglaterra');

INSERT INTO inventario (
	modelo,
    transmissao,
    combustivel,
    marcas_id
)
VALUES
	('BMW-218', 'Automática', 'Gasolina', 1),
    ('XE-2.0D', 'Manual', 'Diesel', 4);  