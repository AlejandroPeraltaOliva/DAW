# 🏆 Sistema de Gestión de un Torneo Deportivo

Proyecto desarrollado para el módulo de **Desarrollo Web en Entorno Cliente** (2º CFGS DAW - Curso 2026/2027).

---

## 👥 Integrantes del Grupo

- **Alumno 1:** Adrián Campos Espejo
- **Alumno 2:** Daniel Copete Jimenez
- **Alumno 3:** Raúl Bueno García
- **Alumno 4:** Alejandro Peralta Oliva
- **Alumno 5:** Aday Trandafir García

---

## 📝 Descripción del Proyecto

Aplicación web interactiva desarrollada en **Vanilla JavaScript** (sin librerías externas) para gestionar torneos deportivos. Todo el almacenamiento de información y la lógica de negocio se procesan **100% en memoria** mediante variables y estructuras de datos locales.

### Resultados de Aprendizaje (RA)
* **RA1:** Selección de arquitecturas y tecnologías de programación sobre clientes Web, identificando sus capacidades y características.
* **RA2:** Escritura y ejecución de sentencias sobre navegadores Web aplicando la sintaxis del lenguaje.

---

## 🛠️ Tecnologías Utilizadas

- **HTML5:** Estructura de la aplicación.
- **CSS3:** Estilos de la interfaz de usuario.
- **JavaScript (ES6+ / Vanilla JS):** Lógica del programa, manipulación del DOM y gestión de eventos.

---

## ⚙️ Funcionalidades del Proyecto (`gestión-torneo.js`)

El core de la aplicación está dividida en cuatro bloques funcionales principales:

### 1. Registro e Inicialización (Datos en Memoria)
* `agregarEquipo(nombre)`: Valida que el nombre introducido no esté vacío ni duplicado, y lo añade al array de equipos.
* `generarEnfrentamientos(equipos)`: Crea de forma automática la combinación de partidos ("todos contra todos") a partir del listado de equipos.

### 2. Lógica de Negocio y Clasificación
* `registrarResultado(idPartido, goles1, goles2)`: Busca un partido por su ID, actualiza el marcador y lo marca como jugado.
* `calcularTablaPosiciones(equipos, partidos)`: Procesa el histórico de partidos para otorgar puntos (3 por victoria, 1 por empate) y retorna la clasificación ordenada.

### 3. Renderizado e Interfaz (DOM)
* `pintarListaEquipos(equipos)`: Muestra en la interfaz la lista de equipos participantes.
* `pintarPartidos(partidos)`: Genera los elementos visuales de los enfrentamientos y sus campos para ingresar marcadores.
* `pintarTablaClasificacion(tablaOrdenada)`: Imprime y actualiza en tiempo real la tabla de posiciones.

### 4. Estadísticas e Interacción Extra
* `obtenerMaximoGoleadorOEstadisticas(partidos)`: Procesa datos globales como el equipo con más goles o la relación de partidos jugados/pendientes.
* `reiniciarTorneo()`: Limpia los arrays de datos y resetea la interfaz para iniciar una nueva competición sin necesidad de recargar la página.

---

## 🚀 Cómo Ejecutar el Proyecto

1. Clona o descarga este repositorio en tu equipo.
2. Abre el archivo `plantilla_base_torneo.html` en cualquier navegador web moderno (Chrome, Firefox, Edge, Safari).
3. ¡Listo! Puedes interactuar registrando equipos, generando el torneo e introduciendo los resultados.

---

## 📦 Estructura del Proyecto

```text
.
├── plantilla_base_torneo.html          # Interfaz principal
└── gestión-torneo.js   # Lógica principal JavaScript y funciones requeridas
```
