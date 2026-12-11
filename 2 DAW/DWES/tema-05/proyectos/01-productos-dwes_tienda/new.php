<?php

/*
Controlador: new.php
Descripción: Muestra formulario en blanco para añadir nuevo producto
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

// Necesito acceder al fichero de categorías
// Generar lista desplegable dinámica a partir de dicho array
$categorias = $productoModel->obtenerCategorias();

// Creo un objeto de la clase Producto inicializado a null
$producto = new Producto();

// Carga de la vista
require_once __DIR__ . '/views/new.view.php';
