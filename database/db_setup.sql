CREATE TABLE Categorias (
    CategoriaID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL
);

CREATE TABLE Fabricantes (
    FabricanteID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL
);

CREATE TABLE SetsLego (
    SetID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(255) NOT NULL,
    AnioLanzamiento INT,


    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    CategoriaID INT,
    FabricanteID INT,
    FOREIGN KEY (CategoriaID) REFERENCES Categorias(CategoriaID),
    FOREIGN KEY (FabricanteID) REFERENCES Fabricantes(FabricanteID)
);

CREATE TABLE Usuarios (
    UsuarioID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) UNIQUE NOT NULL,
    Contrasena NVARCHAR(255) NOT NULL
);

CREATE TABLE Compras (
    CompraID INT PRIMARY KEY IDENTITY(1,1),
    UsuarioID INT,
    SetID INT,
    Fecha DATETIME DEFAULT GETDATE(),
    Cantidad INT NOT NULL,
    Total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID),
    FOREIGN KEY (SetID) REFERENCES SetsLego(SetID)
);

CREATE TABLE Apartados (
    ApartadoID INT PRIMARY KEY IDENTITY(1,1),
    UsuarioID INT,
    SetID INT,
    FechaInicio DATETIME DEFAULT GETDATE(),
    FechaFin DATETIME,
    Estado NVARCHAR(50),
    FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID),
    FOREIGN KEY (SetID) REFERENCES SetsLego(SetID)
);

-- Datos iniciales
INSERT INTO Categorias (Nombre) VALUES ('Star Wars'), ('Harry Potter'), ('City');
INSERT INTO Fabricantes (Nombre) VALUES ('LEGO');
INSERT INTO SetsLego (Nombre, AnioLanzamiento, Precio, Stock, CategoriaID, FabricanteID)
VALUES
('Millennium Falcon', 2020, 159.99, 5, 1, 1),
('Hogwarts Castle', 2019, 399.99, 2, 2, 1);