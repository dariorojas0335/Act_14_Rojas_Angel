# Blueprint de la Aplicación

## Visión General

Esta aplicación gestionará información de empleados y proyectos de construcción. Incluirá funcionalidades de autenticación de usuarios y visualización de datos.

## Diseño y Estilo

La aplicación seguirá un diseño limpio y funcional, inspirado en los bocetos proporcionados por el usuario. Se utilizarán componentes de Material Design para una experiencia de usuario consistente.

### Paleta de Colores (Propuesta Inicial)

*   **Primario:** Azul oscuro (#1A237E)
*   **Acento:** Verde azulado (#00897B)
*   **Fondo:** Gris claro (#F5F5F5)

## Funcionalidades Implementadas

*   **v0.1 (Actual):** Estructura inicial del proyecto con una página de inicio y un cajón de navegación lateral.

## Plan de Desarrollo Actual

### Tarea: Creación de Pantallas de Autenticación y Empleados

1.  **Agregar Dependencia de Navegación:**
    *   Añadir `go_router` a `pubspec.yaml` para gestionar la navegación entre pantallas. (Completado)

2.  **Crear Pantalla de Inicio de Sesión (`login_page.dart`):**
    *   Campo de texto para "Nombre de usuario".
    *   Campo de texto para "Contraseña".
    *   Botón "Listo" para iniciar sesión.
    *   Botón de texto para "¿Olvidaste tu contraseña?".
    *   Botón para navegar a la pantalla de registro.

3.  **Crear Pantalla de Registro (`registro_page.dart`):**
    *   Campo de texto para "Nombre de usuario".
    *   Campo de texto para "Contraseña".
    *   Campo de texto para "Confirmar contraseña".
    *   Campo de texto para "Correo electrónico".
    *   Botón "Listo" para registrar al usuario.
    *   Botón para volver a la pantalla de inicio de sesión.

4.  **Crear Pantalla de Empleados (`empleados_page.dart`):**
    *   Título "Empleados".
    *   Diseño de cuadrícula (`GridView`) para mostrar tarjetas de empleados.
    *   Cada tarjeta mostrará una imagen de perfil, nombre y un breve resumen.
    *   Utilizar datos de ejemplo por ahora.

5.  **Actualizar Navegación Principal (`main.dart`):**
    *   Configurar `GoRouter` con las siguientes rutas:
        *   `/login` (pantalla de inicio de sesión).
        *   `/registro` (pantalla de registro).
        *   `/empleados` (pantalla de empleados).
        *   `/` (redirigirá a `/login`).
    *   Establecer `/login` como la ruta inicial.
