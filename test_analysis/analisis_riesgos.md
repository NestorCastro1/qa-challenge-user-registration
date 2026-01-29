# Análisis Técnico de Riesgos - BIA Energy

### 🐞 1. Registros Duplicados (Race Condition)
- **Riesgo:** Clics múltiples antes de que el servidor responda.
- **Mitigación Sugerida:** Implementar bloqueo del botón en frontend e índices únicos en base de datos.

### 🐞 2. Inyección de Scripts (XSS)
- **Riesgo:** Ingreso de código malicioso en el campo de nombre.
- **Mitigación Sugerida:** Validación y filtrado estricto de los datos ingresados, junto con el uso de Content Security Policy (CSP).

### 🐞 3. Enumeración de Usuarios
- **Riesgo:** Mensajes de error que revelan si un correo ya existe.
- **Mitigación Sugerida:** Mensajes genéricos de respuesta para proteger la privacidad.

### 🐞 4. Inconsistencia por Timeouts
- **Riesgo:** El servidor tarda y el registro queda incompleto.
- **Mitigación Sugerida:** Gestión de estados de carga y manejo de reintentos (retries).