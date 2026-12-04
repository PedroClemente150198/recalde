-- RECALDE seed data
-- No default administrator credentials are created here.
-- Provision the first administrator through a trusted, one-time setup
-- process and store only a password_hash() value.

INSERT INTO roles (id, rol)
VALUES
    (1, 'admin'),
    (2, 'desarrollador'),
    (3, 'operador')
ON DUPLICATE KEY UPDATE rol = VALUES(rol);

INSERT INTO categorias (tipo_categoria, estado)
SELECT 'General', 'activo'
WHERE NOT EXISTS (
    SELECT 1
    FROM categorias
    WHERE tipo_categoria = 'General'
);
