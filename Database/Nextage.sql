PRAGMA foreign_keys = ON;

CREATE table if not exists Cliente (
    ID_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    Nome TEXT NOT NULL,
    Sobrenome TEXT NOT NULL,
    CPF TEXT NOT NULL UNIQUE,
    Cep TEXT NOT NULL,
    Data_nascimento TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    Numero TEXT NOT NULL,
    Data_cadastro TEXT NOT NULL DEFAULT (datetime('now')),
    Ativo INTEGER NOT NULL 1 check (Ativo IN (0, 1))
);

Create table if not exits Usuario (
    ID_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
    Nome TEXT NOT NULL,
    Sobrenome TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE,
    Senha TEXT NOT NULL,
    Perfil TEXT NOT NULL DEFAULT 'Usuario' check (Perfil IN ('Administrador', 'Vendedor')),
    Data_cadastro TEXT NOT NULL DEFAULT (datetime('now')),
    Ativo INTEGER NOT NULL 1 check (Ativo IN (0, 1))
);

Create table if not exists produto (
    ID_Produto INTEGER PRIMARY KEY AUTOINCREMENT,
    Nome TEXT NOT NULL,
    Descricao TEXT NOT NULL,
    Codigo_Barras_SKU TEXT NOT NULL UNIQUE,
    Categoria TEXT NOT NULL,
    Preco_Custo REAL NOT NULL Default 0.00 check (Preco_Custo >= 0),
    Preco_Venda REAL NOT NULL Default 0.00 check (Preco_Venda >= 0),
    Estoque_Atual INTEGER NOT NULL Default 0 check (Estoque_Atual >= 0),
    Estoque_Minimo INTEGER NOT NULL Default 0 check (Estoque_Minimo >= 0),
    Ativo INTEGER NOT NULL 1 check (Ativo IN (0, 1))
);

Create table if not EXISTS Venda (
    ID_Venda Integer PRIMARY KEY AUTOINCREMENT,
    Data_venda TEXT NOT NULL DEFAULT (datetime('now')),
    valor REAL NOT NULL Default 0.00 check (valor >= 0),
    ID_cliente INTEGER NOT NULL,
    Foreign Key (ID_cliente) REFERENCES Cliente(ID_cliente)
);

create table if not exists Item_Venda (
    ID_Venda INTEGER NOT NULL,
    ID_Produto INTEGER NOT NULL,
    VALOR REAL NOT NULL Default 0.00 check (VALOR >= 0),
    Quantidade INTEGER NOT NULL Default 1 check (Quantidade >= 1),
    primary key (ID_Venda, ID_Produto),
    Foreign Key (ID_Venda) REFERENCES Venda(ID_Venda),
    Foreign Key (ID_Produto) REFERENCES Produto(ID_Produto)
);

Create table if not Compras (
    ID_Compra INTEGER PRIMARY KEY AUTOINCREMENT,
    Data_compra TEXT NOT NULL DEFAULT (datetime('now')),
    Valor REAL NOT NULL Default 0.00 check (Valor >= 0),
    ID_Fornecedor INTEGER NOT NULL,
    Foreign Key (ID_Fornecedor) REFERENCES Fornecedor(ID_Fornecedor)
);

Create table if not Exists Produto_Compra (
    ID_Compra INTEGER NOT NULL,
    ID_Produto INTEGER NOT NULL,
    VALOR REAL NOT NULL Default 0.00 check (VALOR >= 0),
    Quantidade INTEGER NOT NULL Default 1 check (Quantidade >= 1),
    primary key (ID_Compra, ID_Produto),
    Foreign Key (ID_Compra) REFERENCES Compras(ID_Compra),
    Foreign Key (ID_Produto) REFERENCES Produto(ID_Produto)
);

Create INDEX IF NOT EXISTS idx_venda_cliente ON Venda(ID_cliente);
Create INDEX IF NOT EXISTS idx_compra_fornecedor ON Compras(ID_Fornecedor);
Create INDEX IF NOT EXISTS idx_prodvendido_prod ON  Produtos_Vendido (ID_Produto);
Create INDEX IF NOT EXISTS idx_prodcompra_prod ON  Produto_Comprado (ID_Produto);
CREATE INDEX IF NOT EXISTS idx_produto_categoria ON Produto(Categoria);

Create trigger IF NOT EXISTS trg_update_estoque_venda
AFTER INSERT ON Produto_Comprado
BEGIN
    UPDATE Produto
    SET Estoque_Atual = Estoque_Atual + NEW.Quantidade
    WHERE ID_Produto = NEW.ID_Produto;
END;