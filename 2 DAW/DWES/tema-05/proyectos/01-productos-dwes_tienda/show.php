<?php

/*
    Controlador: show.php
    Descripción: Muestra todos los detalles de un producto en modo solo lectura
    Parámetros en URL (método GET):
        - id - producto que quiero mostrar
*/

declare(strict_types=1);

// Carga configuración de la BD, la clase Conexion y el modelo Producto
require_once 'config/configDB.php';
require_once 'class/Conexion.php';
require_once 'class/Producto.php';
require_once 'models/ProductoModel.php';

// Obtengo el id del producto
// Lo convierto a entero (readProducto() exige un int); si no llega ningún id, vale 0
$id = (int) ($_GET['id'] ?? 0);

try {

    // Crear conexión
    $db = new Conexion();

    // Cargar el modelo
    $productoModel = new ProductoModel($db->getConexion());

    // Obtener objeto Producto con los detalles (null si el producto no existe)
    $producto = $productoModel->readProducto($id);

    // Si no existe, lanzo una excepción: el bloque catch la llevará a error.view.php
    if (!$producto) {
        throw new Exception('El producto con id ' . $id . ' no existe');
    }

    // Obtener las categorías (array asociativo) para mostrar el nombre de la categoría del producto
    $categorias = $productoModel->obtenerCategorias();

    // Carga de la vista
    require_once __DIR__ . '/views/show.view.php';

} catch (Exception $e) {

    // Cualquier excepción (conexión, consulta, producto inexistente...) se muestra en error.view.php
    // En esa vista tienes disponible el objeto $e
    require_once __DIR__ . '/views/error.view.php';

} finally {

    // Cierro la conexión, si es que llegó a abrirse
    // (si fallase new Conexion(), $db no existiría)
    if (isset($db)) {
        $db->cerrarConexion();
    }
}