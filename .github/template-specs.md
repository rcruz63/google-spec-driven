# Especificaciones del Proyecto: [Nombre del Proyecto]

## 1. Visión General (El "Elevator Pitch")
¿Qué es este proyecto y qué problema principal resuelve?
> *Ejemplo: Una API que sirva como backend para una aplicación complementaria de un libro-juego, gestionando el estado de la partida y el inventario.*

## 2. Usuarios Objetivo (Actores)
¿Quién o qué va a interactuar con el sistema?
- [ ] Usuario final (jugador/cliente)
- [ ] Administrador del sistema
- [ ] Otros sistemas/APIs externas

## 3. Funcionalidades Core (Lo que TIENE que hacer)
Describe las funcionalidades principales en lenguaje natural. No te preocupes por el formato, solo enumera lo que el sistema debe permitir.
- *Ejemplo: El sistema debe permitir al usuario registrarse e iniciar sesión.*
- *Ejemplo: El usuario debe poder actualizar su inventario escaneando un código.*
- *Ejemplo: El administrador debe poder consultar el estado de los servicios mediante un endpoint de health-check.*

## 4. Restricciones y Stack Técnico (El "Cómo")
Define el ecosistema, lenguajes, frameworks o integraciones obligatorias. Esto guiará a la IA en las fases de diseño e implementación.
- **Lenguaje/Framework:** [Ej. Python 3.11+, FastAPI]
- **Infraestructura/Despliegue:** [Ej. Contenerizado con Docker, preparado para despliegue en AWS/Azure]
- **Automatización/Gestión:** [Ej. Integración con Terraform para infraestructura, o Ansible si aplica a configuración]
- **Base de Datos:** [Ej. PostgreSQL para datos relacionales, Redis para caché]

## 5. Fuera del Alcance (Out of Scope)
Tan importante como lo que hace, es lo que NO hace. Esto evita que el agente alucine o añada complejidad innecesaria.
- *Ejemplo: No se implementará pasarela de pagos en esta versión.*
- *Ejemplo: No es necesario desarrollar un frontend o interfaz gráfica, la interacción será puramente vía API REST.*
