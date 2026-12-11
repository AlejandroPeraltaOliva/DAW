<?php

/*
    Controlador: delete.php
    Descripción: Elimina un producto de la tabla productos a partir de su id
                 y muestra de nuevo el listado de productos.
    Parámetros en URL (método GET):
        - id - producto que quiero eliminar
*/

declare(strict_types=1);

// Carga configuración de la BD, la clase Conexion y el modelo Producto
require_once 'config/configDB.php';
require_once 'class/Conexion.php';
require_once 'class/Producto.php';
require_once 'models/ProductoModel.php';

// Obtengo el id del producto
// Lo convierto a entero (deleteProducto() exige un int); si no llega ningún id, vale 0
$id = (int) ($_GET['id'] ?? 0);

try {

    // Crear conexión
    $db = new Conexion();

    // Cargar el modelo
    $productoModel = new ProductoModel($db->getConexion());

    // Elimino el producto
    // deleteProducto() devuelve true si se ha borrado y false si no existía
    // Si el producto está en algún pedido (tabla linea_pedido, ON DELETE RESTRICT),
    // el modelo lanza una Exception y se va al bloque catch
    if ($productoModel->deleteProducto($id)) {
        $notify = 'Producto eliminado correctamente';
    } else {
        $error = 'El producto que quieres eliminar no existe';
    }

    // Vuelvo a obtener los productos para que el listado ya no incluya el eliminado
    // Devuelve un mysqli_result
    $productos = $productoModel->obtenerProductos();

    // Carga de la vista
    require_once __DIR__ . '/views/index.view.php';

} catch (Exception $e) {

    // Cualquier excepción se muestra en error.view.php
    // En esa vista tienes disponible el objeto $e
    require_once __DIR__ . '/views/error.view.php';

} finally {

    // Cierro la conexión, si es que llegó a abrirse
    // (si fallase new Conexion(), $db no existiría)
    if (isset($db)) {
        $db->cerrarConexion();
    }
}