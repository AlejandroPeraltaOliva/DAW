<?php

/*
Controlador: index.php
Descripción: Muestra todos los productos
*/

declare(strict_types=1);

// Carga configuración de la BD, la clase Conexion y el modelo Producto
require_once 'config/configDB.php';
require_once 'class/Conexion.php';
require_once 'class/Producto.php';
require_once 'models/ProductoModel.php';

// Crear conexión
$db = new Conexion();

// Cargar el modelo
// Crear un objeto de la clase ProductoModel
// Se le pasa la conexión.
$productoModel = new ProductoModel($db->getConexion());

// Ejecutamos el método obtenerProductos() de la clase ProductoModel
// Devuelve un mysqli_result
$productos = $productoModel->obtenerProductos();

// Carga de la vista
require_once __DIR__ . '/views/index.view.php';

// Cerrar la conexión aunque no es necesario ya que se cerrará automáticamente al finalizar el script
$db->cerrarConexion();
