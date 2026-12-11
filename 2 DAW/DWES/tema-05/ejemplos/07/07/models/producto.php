<?php

declare(strict_types=1);

class Producto
{
    private mysqli $conexion;

    public function __construct(mysqli $conexion)
    {
        $this->conexion = $conexion;
    }

    public function obtenerProductos(): mysqli_result
    {
        $sql = '
                    SELECT 
                        productos.id, 
                        productos.nombre, 
                        productos.descripcion, 
                        categorias.nombre AS categoria, 
                        productos.stock, 
                        productos.precio 
                    FROM productos 
                    INNER JOIN categorias ON productos.categoria_id = categorias.id 
                    ORDER BY productos.id
        
        ';

        return $this->conexion->query($sql);
    }
}