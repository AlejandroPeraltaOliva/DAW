<?php

/*
Controlador: create.php
Descripción: Añade un nuevo producto a la tabla productos
*/

declare(strict_types=1);

// Carga configuración de la BD, la clase Conexion y el modelo Producto
require_once 'config/configDB.php';
require_once 'class/Conexion.php';
require_once 'class/Producto.php';
require_once 'models/ProductoModel.php';

// Obtengo los detalles del producto desde el formulario
// Recoger datos del formulario
$nombre = $_POST['nombre'] ?? null;
$descripcion = $_POST['descripcion'] ?? null;
$precio = isset($_POST['precio']) ? (float) $_POST['precio'] : null;
$stock = isset($_POST['stock']) ? (int) $_POST['stock'] : null;
$categoria_id = isset($_POST['categoria_id']) ? (int) $_POST['categoria_id'] : null;

// Sin validación

// Creo un objeto de la clase producto a partir de los detalles del formulario
$producto = new Producto(
    null,
    $nombre,
    $descripcion,
    $precio,
    $stock,
    $categoria_id
);

// Crear conexión
$db = new Conexion();

// Cargar el modelo
// Crear un objeto de la clase ProductoModel
// Se le pasa la conexión.
$productoModel = new ProductoModel($db->getConexion());

// Uso el método createProducto para añadir nuevo producto
// Devuelve el id del nuevo producto
if ($productoModel->createProducto($producto)) {
    $notify = 'Producto añadido correctamente';
} else {
    $error = 'Error al añadir el nuevo producto';
}

// Carga de la vista
require_once __DIR__ . '/views/index.view.php';
