# Ejemplo: user story con criterios EARS

### US-1: Inicio de sesión con Google

**Como** usuario registrado, **quiero** iniciar sesión con mi cuenta de Google,
**para** no tener que recordar otra contraseña.

**Prioridad:** Must

**Criterios de aceptación (EARS):**

- [ ] DONDE la pantalla de inicio de sesión, EL SISTEMA DEBE mostrar el botón «Continuar con Google».
- [ ] CUANDO el usuario pulsa «Continuar con Google», EL SISTEMA DEBE redirigir al flujo OAuth de Google.
- [ ] CUANDO Google devuelve un token válido, EL SISTEMA DEBE crear la sesión y redirigir a `/dashboard`.
- [ ] SI el email ya existe asociado a otro proveedor, ENTONCES EL SISTEMA DEBE mostrar un mensaje de error comprensible y no crear sesión.
- [ ] MIENTRAS la sesión esté activa, EL SISTEMA DEBE respetar la política de expiración definida en RNF-2.
