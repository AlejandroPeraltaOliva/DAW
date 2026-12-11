<?php

declare(strict_types=1);

class ProductoModel
{
    private mysqli $conexion;

    /**
     * Constructor: recibe la conexión mediante inyección de dependencias.
     */
    public function __construct(mysqli $conexion)
    {
        $this->conexion = $conexion;
    }

    /**
     * Obtiene todos los productos.
     */
    public function obtenerProductos(): mysqli_result
    {
        try {

            $sql = '
                SELECT
                    productos.id,
                    productos.nombre,
                    productos.descripcion,
                    categorias.nombre AS categoria,
                    productos.stock,
                    productos.precio
                FROM productos
                INNER JOIN categorias
                    ON productos.categoria_id = categorias.id
                ORDER BY productos.id
            ';

            return $this->conexion->query($sql);

        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al obtener los productos: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        }
    }

    /**
     * Obtiene todos los productos.
     */
    public function obtenerCategorias(): mysqli_result
    {
        try {

            $sql = "SELECT id, nombre as categoria FROM categorias ORDER BY nombre ASC";

            // Ejecuto Prepare
            // Devuelve un objeto de la clase mysqli_stmt
            $stmt = $this->conexion->prepare($sql);

            // Ejecuto el  comando sql
            $stmt->execute();

            // Array asociativo con las categorias
            // Obtengo objeto de la clase mysqli_result
            $temas = $stmt->fetchAll(MYSQLI_ASSOC);

            // devuelvo el array asociativo
            return $temas;
        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al obtener las categorias: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        } 
    }

    /*
        Método: createProducto
        Descripción: Añade nuevo producto a la tabla productos
        Parámetros:
            - $producto: objeto de la clase Producto
    */
    public function createProducto(Producto $producto){

        try {

        $prepare_sql = '
            INSERT INTO productos (
                id,
                nombre,
                descripcon,
                precio,
                stock,
                categoria_id
            ) VALUES (null, ?, ?, ?, ?, ?)
        ';

        // Obtengo objeto clase mysqli_stmt
        $stmt = $this->conexion->prepare($prepare_sql);

        // Vincular parámetros con el objeto $producto
        $stmt->bind_param(
            'ssdii',
            $producto->nombre,
            $producto->descripcion,
            $producto->precio,
            $producto->stock,
            $producto->categoria_id    
        );

        return $stmt->execute();

        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al añadir nuevo producto: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        } 

    }

    /*
        Método: readProducto($id)
        Descripción: Obtiene en un objeto de la clase producto, todos los detalles del 
        producto a editar
        Parámetros:
            - $id - producto
        Devuelve:
            - Objeto de la clase producto
    */
    public function readProducto(int $id){

        try {

        $prepare_sql = '
            SELECT id, nombre, descripcion, precio, stock, categoria_id 
            FROM productos WHERE id = ? LIMIT 1;
        ';

        // Obtengo objeto clase mysqli_stmt
        $stmt = $this->conexion->prepare($prepare_sql);

        // Vincular parámetros con el objeto $producto
        $stmt->bind_param(
            'i',
            $id   
        );

        $stmt->execute();

        return $stmt->fetch();

        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al añadir nuevo producto: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        } 

    }

    /*
        Método: updateProducto($producto, $id)
        Descripción: actualiza los detalles de un producto
        Parámetros:
            - $producto (objeto de la clase Producto)
            - $id - id del producto
    */
    public function updateProducto(Producto $producto, int $id){
        try {

        $prepare_sql = '
            UPDATE productos SET
                nombre = ?,
                descripcion = ?,
                precio = ?,
                stock = ?,
                categoria_id = ?
            WHERE id = ?
        ';

        // Obtengo objeto clase mysqli_stmt
        $stmt = $this->conexion->prepare($prepare_sql);

        // Vincular parámetros con el objeto $producto
        $stmt->bind_param('ssdiii',
            $producto->nombre,
            $producto->descripcion,
            $producto->precio,
            $producto->stock,
            $producto->categoria_id,
            $id
        );

        return $stmt->execute();

        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al añadir nuevo producto: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        } 
    }

    /*
        Método: showProducto($id)
        Descripción: Obtiene los detalles de UN producto, incluido el nombre de su categoría
        Parámetros:
            - $id - id del producto
        Devuelve:
            - Objeto con los datos del producto, o null si no existe
    */
    public function showProducto(int $id): ?object
    {
        try {

            $prepare_sql = '
                SELECT
                    productos.id,
                    productos.nombre,
                    productos.descripcion,
                    productos.precio,
                    productos.stock,
                    categorias.nombre AS categoria,
                    productos.create_up,
                    productos.update_up
                FROM productos
                INNER JOIN categorias
                    ON productos.categoria_id = categorias.id
                WHERE productos.id = ?
                LIMIT 1
            ';

            // Obtengo objeto clase mysqli_stmt
            $stmt = $this->conexion->prepare($prepare_sql);

            // Vincular el parámetro (i = entero)
            $stmt->bind_param('i', $id);

            $stmt->execute();

            // get_result() devuelve un objeto mysqli_result con las filas encontradas
            $resultado = $stmt->get_result();

            // fetch_object() devuelve la fila como objeto; si no hay ninguna, devolvemos null
            return $resultado->fetch_object() ?: null;

        } catch (mysqli_sql_exception $e) {

            throw new Exception(
                'Error al obtener el producto: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        }
    }

    /*
        Método: deleteProducto($id)
        Descripción: Elimina un producto de la tabla productos
        Parámetros:
            - $id - id del producto
        Devuelve:
            - true si se ha eliminado el producto, false si no existía
    */
     public function deleteProducto(int $id): bool
    {
        try {

            $prepare_sql = 'DELETE FROM productos WHERE id = ? LIMIT 1';

            // Obtengo objeto clase mysqli_stmt
            $stmt = $this->conexion->prepare($prepare_sql);

            // Vincular el parámetro (i = entero)
            $stmt->bind_param('i', $id);

            $stmt->execute();

            // affected_rows indica cuántas filas se han borrado: 1 si existía, 0 si no
            return $stmt->affected_rows > 0;

        } catch (mysqli_sql_exception $e) {

            // Capturo la excepción de mysqli y la relanzo como Exception
            throw new Exception(
                'Error al eliminar el producto: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        }
    }
}