<?php

declare(strict_types=1);

require_once 'config/Conexion.php';
require_once 'models/Producto.php';

// Crear conexión
$db = new Conexion();

// Crear objeto Producto utilizando la conexión existente
$producto = new Producto($db->getConexion());

// Obtener productos
$productos = $producto->obtenerProductos();

// Carga de la vista 
require_once __DIR__ . '/views/index.view.php';

// Cerrar la conexión aunque no es necesario ya que se cerrará automáticamente al finalizar el script
$db->cerrarConexion();

