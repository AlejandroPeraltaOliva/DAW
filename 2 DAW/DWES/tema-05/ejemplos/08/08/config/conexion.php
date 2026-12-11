<?php

declare(strict_types=1);

class Conexion
{
    // Datos de conexión
    private const HOST = 'localhost';
    private const USUARIO = 'user_dwes_tienda';
    private const PASSWORD = '123456';
    private const BASE_DATOS = 'dwes_tienda';

    // Objeto de conexión
    private mysqli $conexion;

    /**
     * Constructor: establece la conexión con la base de datos.
     */
    public function __construct()
    {
        try {
            // Configurar mysqli para lanzar excepciones
            mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

            // Establecer conexión
            $this->conexion = new mysqli(
                self::HOST,
                self::USUARIO,
                self::PASSWORD,
                self::BASE_DATOS
            );

            // Establecer juego de caracteres
            $this->conexion->set_charset('utf8mb4');

        } catch (mysqli_sql_exception $e) {

            // Capturar errores de conexión

            // Lanzar una excepción con un mensaje más amigable
            throw new Exception(
                'Error al conectar con la base de datos: ' . $e->getMessage(),
                (int) $e->getCode(),
                $e
            );
        }
    }

    /**
     * Devuelve el objeto de conexión mysqli.
     */
    public function getConexion(): mysqli
    {
        return $this->conexion;
    }

    /**
     * Cierra la conexión con la base de datos.
     */
    public function cerrarConexion(): void
    {
        $this->conexion->close();
    }
}