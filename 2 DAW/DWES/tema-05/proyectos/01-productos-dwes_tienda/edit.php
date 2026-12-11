<?php

/*
Controlador: edit.php
Descripción: Muestra un formulario con los detalles del producto seleccionado
Parámetros en URL (método GET):
    id producto que quiero editar
*/

declare(strict_types=1);

// Carga configuración de la BD, la clase Conexion y el modelo Producto
require_once 'config/configDB.php';
require_once 'class/Conexion.php';
require_once 'class/Producto.php';
require_once 'models/ProductoModel.php';

// Obtengo el id del producto
$id = isset($_GET['id']) ? (int) $_GET['id'] : null;

// Crear conexión
$db = new Conexion();

// Cargar el modelo
$productoModel = new ProductoModel($db->getConexion());

// Obtener objeto del producto a editar
$producto = $productoModel->readProducto($id);

// Carga de la vista
require_once __DIR__ . '/views/edit.view.php';
