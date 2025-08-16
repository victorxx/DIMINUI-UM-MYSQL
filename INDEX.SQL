-- Tabela de produtos
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    estoque INT NOT NULL
) ENGINE=InnoDB;

-- Tabela de pedidos
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT,
    quantidade INT,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
) ENGINE=InnoDB;
-- Inserir produtos com diferentes níveis de estoque
INSERT INTO produtos (nome, estoque) VALUES
('Café Expresso', 5),
('Café Latte', 0), -- sem estoque
('Café Gelado', 10);

-- Inicia a transação
START TRANSACTION;

-- 1. Verifica se o produto tem estoque suficiente
SELECT estoque FROM produtos WHERE id = 1;

-- 2. Atualiza o estoque (diminui 1 unidade)
UPDATE produtos
SET estoque = estoque - 1
WHERE id = 1 AND estoque > 0;

-- 3. Verifica se o update afetou 1 linha (estoque suficiente)
-- (em código de aplicação, você checaria a variável ROW_COUNT)
-- Aqui seguimos com o INSERT assumindo que o estoque foi reduzido.

-- 4. Registra o pedido
INSERT INTO pedidos (produto_id, quantidade)
VALUES (1, 1);

-- 5. Tudo certo? Confirma a transação
COMMIT;

