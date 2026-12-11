<!doctype html>
<html lang="es">

<head>
    <!-- Cargar HEAD de la página -->
    <?php require_once __DIR__ . '/layouts/head.layout.php'; ?>
    <title>Proyecto 5.1 - Productos - clase mysqli</title>
</head>

<body>
    <!-- capa principal de la aplicación -->
    <div class="container mt-3">

        <!-- cabecera HEADER de la aplicación -->
        <?php require_once __DIR__ . '/partials/header.partial.php'; ?>

        <!-- contenido principal de la aplicación -->
        <main>
            <div class="content">
                <legend>Detalles del Producto</legend>

                <!-- Formulario sólo de lectura: no tiene action ni botón de envío -->
                <form>
                    <!-- id -->
                    <div class="mb-3">
                        <label for="id" class="form-label">Id:</label>
                        <input type="text" class="form-control" id="id" value="<?= $producto->id ?>" readonly>
                    </div>
                    <!-- nombre -->
                    <div class="mb-3">
                        <label for="nombre" class="form-label">Nombre:</label>
                        <input type="text" class="form-control" id="nombre" value="<?= $producto->nombre ?>" readonly>
                    </div>
                    <!-- descripción -->
                    <div class="mb-3">
                        <label for="descripcion" class="form-label">Descripción:</label>
                        <input type="text" class="form-control" id="descripcion" value="<?= $producto->descripcion ?>" readonly>
                    </div>
                    <!-- categoría -->
                    <!-- Select bloqueado (disabled): recorre el array $categorias y marca la del producto -->
                    <div class="mb-3">
                        <label for="categoria" class="form-label">Categoría:</label>
                        <select class="form-select" id="categoria" disabled>
                            <?php foreach ($categorias as $categoria) : ?>
                                <option value="<?= $categoria['id'] ?>" <?= ($producto->categoria_id == $categoria['id']) ? 'selected' : '' ?>>
                                    <?= $categoria['categoria'] ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <!-- stock -->
                    <div class="mb-3">
                        <label for="stock" class="form-label">Stock:</label>
                        <input type="number" class="form-control" id="stock" value="<?= $producto->stock ?>" readonly>
                    </div>
                    <!-- precio -->
                    <div class="mb-3">
                        <label for="precio" class="form-label">Precio:</label>
                        <input type="number" step="0.01" class="form-control" id="precio" value="<?= $producto->precio ?>" readonly>
                    </div>
                    <br>
                    <div class="btn-group" role="group">
                        <a class="btn-solid theme-primary" href="index.php" role="button">Volver</a>
                    </div>
                </form>
            </div>
        </main>

        <!-- pie de página de la aplicación -->
        <?php require_once __DIR__ . '/partials/footer.partial.php'; ?>

        <!-- js bootstrap básico 6.0 -->
        <?php require_once __DIR__ . '/layouts/js_bootstrap.php'; ?>

    </div>
</body>

</html>