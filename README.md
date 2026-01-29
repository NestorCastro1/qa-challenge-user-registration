# QA Challenge

Este documento presenta la resolución del QA Challenge solicitado,
cubriendo el análisis funcional, técnico y de automatización
del flujo de registro de usuarios.

El contenido está organizado por secciones para facilitar su revisión
y reflejar el razonamiento aplicado durante el proceso de pruebas.

## 1. Pruebas Manuales (GHERKIN) - Registro de usuario
Carpeta:
- `features/`

Archivo:
- `registro_usuario.feature`

Contiene los escenarios de prueba funcionales del formulario de registro,
cubriendo flujos positivos, negativos, validaciones de formato, riesgos,
reglas de negocio, seguridad básica y prevención de efectos secundarios.

### Enfoque de pruebas

Los escenarios fueron diseñados priorizando la claridad, 
mantenibilidad y trazabilidad con los requerimientos del sistema.

Se utilizó **Scenario Outline** únicamente cuando múltiples validaciones
compartían la misma lógica y diferían solo en los datos de entrada,
evitando duplicación innecesaria de escenarios.

Para validaciones puntuales o riesgos específicos
(seguridad, concurrencia, comportamiento anómalo),
se definieron escenarios individuales y explícitos.

### Riesgos y posibles bugs identificados
Carpeta:
- `test_analysis/`

Archivo:
- `analisis_riesgos.md`

- **Registros duplicados:** múltiples clics en *Registrarse* pueden generar
  solicitudes concurrentes si no existe control adecuado.
- **Inyección de scripts (XSS):** validaciones insuficientes en campos de texto
  podrían permitir la ejecución de código malicioso.
- **Exposición de información:** mensajes de error demasiado específicos
  pueden facilitar la enumeración de usuarios existentes.

Estos riesgos deben validarse tanto en frontend como en backend
para asegurar consistencia de datos, seguridad y correcta experiencia de usuario.

## 2. API Testing
Carpeta:
- `api-testing/`

Archivo:
- `pruebas_api_registro_usuario.md`

Incluye los casos de prueba para el endpoint de registro de usuarios,
validando estados HTTP, respuestas, reglas de negocio, duplicidad de
datos y manejo de errores.

## 3. Base de datos
Carpeta:
- `SQL/`

Archivo:
- `base-datos.sql`

Incluye consultas de apoyo para validación de datos,
integridad y consideraciones de performance relevantes desde QA.

## 4. IA y Automatización
Carpeta:
- `automatizacion/`

Archivo:
- `ia_automatizacion.md`

Este archivo contiene:

- Definición de automatización de pruebas.
- Prompt profesional para generar tests automatizados con IA,
  alineado a estándares ISTQB y entornos enterprise.
- Criterios para evaluar la calidad, corrección y mantenibilidad
  del código generado, tanto en frontend como en backend.
