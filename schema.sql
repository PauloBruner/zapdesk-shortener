CREATE TABLE usuarios (
id INT IDENTITY PRIMARY KEY,
nome NVARCHAR(100),
email NVARCHAR(150),
senha NVARCHAR(200),
username NVARCHAR(50),
plano NVARCHAR(20),
data_criacao DATETIME DEFAULT GETDATE()
);

CREATE TABLE links (
id INT IDENTITY PRIMARY KEY,
usuario_id INT,
slug NVARCHAR(100),
url_destino NVARCHAR(MAX),
total_cliques INT DEFAULT 0,
data_criacao DATETIME DEFAULT GETDATE()
);

CREATE TABLE cliques (
id INT IDENTITY PRIMARY KEY,
link_id INT,
ip NVARCHAR(50),
pais NVARCHAR(50),
navegador NVARCHAR(100),
data DATETIME DEFAULT GETDATE()
);