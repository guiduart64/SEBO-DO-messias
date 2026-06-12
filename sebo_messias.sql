CREATE DATABASE IF NOT EXISTS sebo_messias;
USE sebo_messias;

CREATE TABLE categorias(
 id_categoria INT AUTO_INCREMENT PRIMARY KEY,
 nome_categoria VARCHAR(100) NOT NULL
);

CREATE TABLE livros(
 id_livro INT AUTO_INCREMENT PRIMARY KEY,
 titulo VARCHAR(200) NOT NULL,
 autor VARCHAR(150) NOT NULL,
 descricao TEXT,
 imagem_url VARCHAR(500),
 id_categoria INT,
 FOREIGN KEY(id_categoria) REFERENCES categorias(id_categoria)
);

INSERT INTO categorias(nome_categoria)
VALUES ('Clássico'),('Filosofia'),('HQ'),('Romance');

INSERT INTO livros(titulo,autor,descricao,imagem_url,id_categoria)
VALUES
('Dom Casmurro','Machado de Assis','Clássico brasileiro','https://images.unsplash.com/photo-1512820790803-83ca734da794',1),
('1984','George Orwell','Distopia clássica','https://images.unsplash.com/photo-1495446815901-a7297e633e8d',1);
