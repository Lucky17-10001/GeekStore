DROP DATABASE IF EXISTS db_geekstore;
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
CREATE DATABASE db_geekstore;

USE db_geekstore;
SET NAMES utf8mb4;

CREATE TABLE produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    descricao TEXT NOT NULL,
    marca VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    quantidade INT NOT NULL,
    imagem_url TEXT NOT NULL,
    data_lancamento DATE,
    condicao VARCHAR(10) NOT NULL,
    destaque BOOLEAN NOT NULL DEFAULT FALSE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO produto (nome, categoria, descricao, marca, preco, quantidade, imagem_url, data_lancamento, condicao, destaque) VALUES
('Espada de Energia Arcana', 'Colecionáveis', 'Réplica decorativa de uma espada de fantasia com detalhes luminosos.', 'Mythic Forge', 249.90, 8, 'https://m.media-amazon.com/images/I/61kJf1arYZL._AC_UF350,350_QL80_.jpg', '2026-03-15', 'novo', TRUE),
('Teclado Mecânico RGB', 'Tecnologia', 'Teclado mecânico com iluminação RGB e switches táteis.', 'HyperCore', 189.90, 15, 'https://cdn.iset.io/assets/00665/produtos/3621/teclado_hyperx_alloy_origins_core_rgb_tkl_abnt2_-_hx-kb7rdx-br_01.png', '2026-01-20', 'usado', TRUE),
('Action Figure Homura', 'Anime', 'Figura de ação detalhada de Homura Akemi de Madoka Magica.', 'AnimeVerse', 129.90, 12, 'https://img.sugotoys.com.au/images/20261127111256/Good-Smile-Company-Nendoroid-Homura-Akemi-Walpurgisnacht-Rising-Ver-Ba-0.jpg', '2026-02-10', 'novo', FALSE),
('Mangá: Tokyo Ghoul Vol. 1 ao 14', 'Mangás', 'Coleção de 14 volumes de Tokyo Ghoul.', 'PaperMoon', 250.90, 25, 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcQyEJrs8Oc3zAWAcFmVzQeFyLhkZ5Wi0_vkdn_3e5QE1jWxhGmMGdHpQHIbv6eWw5bXwgNr4qe3CdOcy57-M958jLnsuRwnnw', '2026-05-01', 'novo', FALSE),
('Coleção de Miniaturas Steampunk', 'Colecionáveis', 'Conjunto de miniaturas steampunk para exibição.', 'SteamWorks', 149.90, 5, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTy_FjXP84dWjBxzqLBaGX_DkYBGSWeBFDUKThUwHcJgw&s', '2026-03-25', 'usado', TRUE),
('Fone de Ouvido Surround Sound', 'Acessórios', 'Fone de ouvido com som surround e microfone integrado.', 'SoundWave', 199.90, 10, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQWDQvzkYD5BHt4tZGLafJ37JbmxJPKCyKyy6vReFSrA&s=10', '2026-02-28', 'novo', TRUE);

USE db_geekstore;
SELECT * FROM produto;