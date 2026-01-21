-- Crear la base de datos
CREATE DATABASE PhotoApiDB;

-- Usar la base de datos
USE PhotoApiDB;

-- ============================================
-- TABLAS DE API EXTERNA (JSONPlaceholder)
-- ============================================

-- Tabla de Usuarios (de API externa)
CREATE TABLE Users (
    Id INT PRIMARY KEY,  -- No IDENTITY porque viene de API externa
    Name NVARCHAR(200) NOT NULL,
    Username NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(50),
    Website NVARCHAR(200),
    -- Address fields
    Street NVARCHAR(200),
    Suite NVARCHAR(100),
    City NVARCHAR(100),
    Zipcode NVARCHAR(20),
    Lat DECIMAL(10, 7),
    Lng DECIMAL(10, 7),
    -- Company fields
    CompanyName NVARCHAR(200),
    CompanyCatchPhrase NVARCHAR(300),
    CompanyBs NVARCHAR(300),
    -- Control
    ImportedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    LastSyncAt DATETIME2
);


-- Tabla de Álbumes (de API externa)
CREATE TABLE Albums (
    Id INT PRIMARY KEY,  -- No IDENTITY porque viene de API externa
    UserId INT NOT NULL,
    Title NVARCHAR(500) NOT NULL,
    ImportedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    LastSyncAt DATETIME2,
    CONSTRAINT FK_Albums_Users FOREIGN KEY (UserId) 
        REFERENCES Users(Id) ON DELETE CASCADE
);


-- Tabla de Fotos (de API externa)
CREATE TABLE Photos (
    Id INT PRIMARY KEY,  -- No IDENTITY porque viene de API externa
    AlbumId INT NOT NULL,
    Title NVARCHAR(500) NOT NULL,
    Url NVARCHAR(500) NOT NULL,
    ThumbnailUrl NVARCHAR(500),
    ImportedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    LastSyncAt DATETIME2,
    CONSTRAINT FK_Photos_Albums FOREIGN KEY (AlbumId) 
        REFERENCES Albums(Id) ON DELETE CASCADE
);


-- ============================================
-- TABLAS PROPIAS DE LA API
-- ============================================

-- Tabla de Categorías
CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500),
    IconUrl NVARCHAR(300),
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2
);


-- Tabla de Tags/Etiquetas
CREATE TABLE Tags (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL UNIQUE,
    Color NVARCHAR(7) DEFAULT '#3B82F6', -- Color hex
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);


-- Tabla de Comentarios en Fotos
CREATE TABLE PhotoComments (
    Id INT PRIMARY KEY IDENTITY(1,1),
    PhotoId INT NOT NULL,
    UserId INT NOT NULL,
    Comment NVARCHAR(1000) NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    IsApproved BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2,
    CONSTRAINT FK_PhotoComments_Photos FOREIGN KEY (PhotoId) 
        REFERENCES Photos(Id) ON DELETE CASCADE,
    CONSTRAINT FK_PhotoComments_Users FOREIGN KEY (UserId) 
        REFERENCES Users(Id) ON DELETE NO ACTION
);


-- Tabla de Favoritos (Fotos guardadas por usuarios)
CREATE TABLE Favorites (
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL,
    PhotoId INT NOT NULL,
    Note NVARCHAR(300),
    CreatedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    CONSTRAINT FK_Favorites_Users FOREIGN KEY (UserId) 
        REFERENCES Users(Id) ON DELETE CASCADE,
    CONSTRAINT FK_Favorites_Photos FOREIGN KEY (PhotoId) 
        REFERENCES Photos(Id) ON DELETE NO ACTION,
    CONSTRAINT UQ_Favorites_UserPhoto UNIQUE (UserId, PhotoId)
);


-- Tabla intermedia: Fotos y Categorías (muchos a muchos)
CREATE TABLE PhotoCategories (
    PhotoId INT NOT NULL,
    CategoryId INT NOT NULL,
    AssignedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    PRIMARY KEY (PhotoId, CategoryId),
    CONSTRAINT FK_PhotoCategories_Photos FOREIGN KEY (PhotoId) 
        REFERENCES Photos(Id) ON DELETE CASCADE,
    CONSTRAINT FK_PhotoCategories_Categories FOREIGN KEY (CategoryId) 
        REFERENCES Categories(Id) ON DELETE CASCADE
);


-- Tabla intermedia: Fotos y Tags (muchos a muchos)
CREATE TABLE PhotoTags (
    PhotoId INT NOT NULL,
    TagId INT NOT NULL,
    AssignedAt DATETIME2 NOT NULL DEFAULT GETUTCDATE(),
    PRIMARY KEY (PhotoId, TagId),
    CONSTRAINT FK_PhotoTags_Photos FOREIGN KEY (PhotoId) 
        REFERENCES Photos(Id) ON DELETE CASCADE,
    CONSTRAINT FK_PhotoTags_Tags FOREIGN KEY (TagId) 
        REFERENCES Tags(Id) ON DELETE CASCADE
);


-- Índices para mejorar el rendimiento
CREATE INDEX IX_Albums_UserId ON Albums(UserId);
CREATE INDEX IX_Photos_AlbumId ON Photos(AlbumId);
CREATE INDEX IX_PhotoComments_PhotoId ON PhotoComments(PhotoId);
CREATE INDEX IX_PhotoComments_UserId ON PhotoComments(UserId);
CREATE INDEX IX_Favorites_UserId ON Favorites(UserId);
CREATE INDEX IX_Favorites_PhotoId ON Favorites(PhotoId);

-- ============================================
-- INSERTS DE EJEMPLO PARA TABLAS PROPIAS
-- ============================================

-- Insertar Categorías
INSERT INTO Categories (Name, Description, IconUrl) VALUES
('Paisajes', 'Fotografías de paisajes naturales y urbanos', 'https://api.iconify.design/mdi:landscape.svg'),
('Retratos', 'Fotografías de personas y retratos artísticos', 'https://api.iconify.design/mdi:account.svg'),
('Arquitectura', 'Edificios y estructuras arquitectónicas', 'https://api.iconify.design/mdi:office-building.svg'),
('Naturaleza', 'Flora, fauna y vida silvestre', 'https://api.iconify.design/mdi:tree.svg'),
('Abstracto', 'Arte abstracto y conceptual', 'https://api.iconify.design/mdi:palette.svg');


-- Insertar Tags
INSERT INTO Tags (Name, Color) VALUES
('Vintage', '#8B4513'),
('Blanco y Negro', '#000000'),
('HDR', '#FF6B6B'),
('Macro', '#4ECDC4'),
('Noche', '#1A1A2E'),
('Día', '#FFD93D'),
('Primavera', '#95E1D3'),
('Verano', '#F38181'),
('Otoño', '#AA4203'),
('Invierno', '#00B4D8');


-- NOTA: Los siguientes INSERT son ejemplos para cuando ya tengas datos de la API externa
-- Descomentar y ajustar los IDs según los datos reales importados

-- Insertar Comentarios de ejemplo (asumiendo que existen UserId=1 y PhotoId=1 de la API)
/*
INSERT INTO PhotoComments (PhotoId, UserId, Comment, Rating) VALUES
(1, 2, 'Increíble fotografía, me encanta la composición', 5),
(1, 3, 'Los colores son espectaculares', 4),
(2, 1, 'Muy buen ángulo de captura', 5),
(3, 2, 'Interesante perspectiva', 4);

*/

-- Insertar Favoritos de ejemplo
/*
INSERT INTO Favorites (UserId, PhotoId, Note) VALUES
(1, 5, 'Para usar como fondo de pantalla'),
(1, 12, 'Inspiración para mi próximo proyecto'),
(2, 3, 'Me recuerda a mi viaje'),
(3, 8, NULL);

*/

-- Asignar Categorías a Fotos
/*
INSERT INTO PhotoCategories (PhotoId, CategoryId) VALUES
(1, 1), -- Foto 1 es Paisaje
(2, 2), -- Foto 2 es Retrato
(3, 3), -- Foto 3 es Arquitectura
(4, 1), -- Foto 4 es Paisaje
(5, 4); -- Foto 5 es Naturaleza

*/

-- Asignar Tags a Fotos
/*
INSERT INTO PhotoTags (PhotoId, TagId) VALUES
(1, 6), -- Foto 1 tiene tag "Día"
(1, 8), -- Foto 1 tiene tag "Verano"
(2, 2), -- Foto 2 tiene tag "Blanco y Negro"
(3, 1), -- Foto 3 tiene tag "Vintage"
(4, 5), -- Foto 4 tiene tag "Noche"
(5, 4); -- Foto 5 tiene tag "Macro"

*/





-- ============================================
-- CONSULTAS ÚTILES
-- ============================================

-- Ver todas las categorías activas
SELECT * FROM Categories WHERE IsActive = 1;

-- Ver todos los tags disponibles
SELECT * FROM Tags ORDER BY Name;

-- Ver fotos con sus categorías (cuando tengas datos)
/*
SELECT 
    p.Id, p.Title, p.Url,
    STRING_AGG(c.Name, ', ') AS Categories
FROM Photos p
LEFT JOIN PhotoCategories pc ON p.Id = pc.PhotoId
LEFT JOIN Categories c ON pc.CategoryId = c.Id
GROUP BY p.Id, p.Title, p.Url;
*/

-- Ver fotos con sus tags (cuando tengas datos)
/*
SELECT 
    p.Id, p.Title,
    STRING_AGG(t.Name, ', ') AS Tags
FROM Photos p
LEFT JOIN PhotoTags pt ON p.Id = pt.PhotoId
LEFT JOIN Tags t ON pt.TagId = t.Id
GROUP BY p.Id, p.Title;
*/

-- Ver comentarios de una foto específica
/*
SELECT 
    pc.Comment, pc.Rating, pc.CreatedAt,
    u.Name AS UserName, u.Username
FROM PhotoComments pc
INNER JOIN Users u ON pc.UserId = u.Id
WHERE pc.PhotoId = 1
ORDER BY pc.CreatedAt DESC;
*/

-- Ver favoritos de un usuario
/*
SELECT 
    f.Id, f.Note, f.CreatedAt,
    p.Title AS PhotoTitle, p.Url,
    a.Title AS AlbumTitle
FROM Favorites f
INNER JOIN Photos p ON f.PhotoId = p.Id
INNER JOIN Albums a ON p.AlbumId = a.Id
WHERE f.UserId = 1
ORDER BY f.CreatedAt DESC;
*/