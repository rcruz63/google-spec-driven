# Patrones EARS (Easy Approach to Requirements Syntax)

> You will use the spec mode to generate the Kiro requirement file. These requirements are written in the form of user stories with acceptance criteria in Easy Approach to Requirements Syntax (EARS) notation.

Las user stories capturan **valor para el usuario**. Los criterios de aceptación deben ser **requisitos formales verificables** en notación EARS, no frases vagas ni checklist sin estructura.

## Tabla de patrones

| Patrón | Plantilla (es-ES) | Cuándo usarlo |
|--------|-------------------|---------------|
| **Ubicuo** | EL SISTEMA DEBE {respuesta}. | Siempre activo, sin disparador |
| **Evento** | CUANDO {disparador}, EL SISTEMA DEBE {respuesta}. | Acción o evento concreto |
| **Estado** | MIENTRAS {estado}, EL SISTEMA DEBE {respuesta}. | Condición que persiste en el tiempo |
| **No deseado** | SI {condición}, ENTONCES EL SISTEMA DEBE {respuesta}. | Errores, excepciones, casos límite |
| **Opcional** | DONDE {característica}, EL SISTEMA DEBE {respuesta}. | Variante o contexto específico |

Equivalentes en inglés (referencia): `WHEN`, `WHILE`, `IF … THEN`, `WHERE`, `THE SYSTEM SHALL`.

## Mal vs bien

| ❌ Mal (checklist vaga) | ✅ Bien (EARS) |
|------------------------|----------------|
| Botón de Google visible | DONDE la pantalla de login, EL SISTEMA DEBE mostrar el botón «Continuar con Google». |
| Maneja errores bien | SI la autenticación falla, ENTONCES EL SISTEMA DEBE mostrar un mensaje de error y permanecer en `/login`. |
| Respuesta rápida | CUANDO la API reciba una petición autenticada, EL SISTEMA DEBE responder en menos de 200 ms (p95). |

Ejemplo completo de user story: [examples/ears-user-story.md](../examples/ears-user-story.md)
