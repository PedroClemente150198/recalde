# RECALDE

Aplicación MVC en PHP para gestión de clientes, pedidos, ventas, inventario, perfil e historial.

## Requisitos

- PHP 8.1+ con extensiones `pdo` y `pdo_mysql`
- MySQL 8+ (o MariaDB compatible)
- Apache con `mod_rewrite` habilitado (recomendado)
- Composer

## Configuración rápida

1. Crea una base de datos y un usuario específico de aplicación con privilegios mínimos:

```sql
CREATE DATABASE RECALDE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'recalde_app'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_LONG_RANDOM_PASSWORD';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX
ON RECALDE.* TO 'recalde_app'@'localhost';
FLUSH PRIVILEGES;
```

2. Importa el esquema y los datos de catálogo:

```bash
mysql -u recalde_app -p RECALDE < storage/schema.sql
mysql -u recalde_app -p RECALDE < storage/seed.sql
```

3. Instala dependencias y configura el entorno:

```bash
composer install --no-dev --classmap-authoritative
cp .env.example .env
```

Edita `.env` con credenciales propias. No reutilices credenciales publicadas ni guardes `.env` en Git.

4. Configura el primer administrador mediante un proceso de aprovisionamiento seguro fuera del repositorio. La contraseña debe generarse con `password_hash($password, PASSWORD_DEFAULT)`. No existen usuarios ni contraseñas predeterminados.

## Ejecución

### Apache (recomendado)

- Producción: apunta el `DocumentRoot` a `/var/www/html/recalde/public`.
- No expongas `src/`, `config/`, `storage/`, `vendor/` ni archivos de entorno desde el servidor web.

### Servidor embebido de PHP (solo desarrollo)

```bash
php -S 127.0.0.1:8000 -t public
```

Luego abre `http://127.0.0.1:8000/?route=login`.

## Seguridad

- Usa `password_hash/password_verify` para credenciales.
- Mantén `APP_DEBUG=0` en producción.
- Configura HTTPS y cookies de sesión `Secure`, `HttpOnly` y `SameSite=Lax`.
- No publiques secretos, datos personales, copias ZIP ni dependencias generadas.
- Rota inmediatamente cualquier credencial que haya sido publicada, aunque después se elimine del repositorio.
- El historial de Git debe sanearse por separado si alguna credencial fue confirmada en commits anteriores.
- Las cuentas existentes con credenciales predeterminadas deben cambiar su contraseña antes de volver a habilitar el acceso.

## Medidas personalizadas por persona

El módulo de pedidos permite capturar medidas por persona dentro de cada producto del pedido. La suma de cantidades por medidas no debe superar la cantidad del producto.

## Cartera y abonos

El módulo Ventas permite registrar pagos parciales y consultar el total abonado, saldo pendiente y estado de pago.
