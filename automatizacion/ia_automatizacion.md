## IA y Automatización

## 1. ¿Qué es la automatización de pruebas?

Entiendo la automatización de pruebas como el uso de herramientas, frameworks y scripts
para ejecutar casos de prueba de manera repetible, rápida y confiable,
especialmente en entornos donde el sistema cambia de forma constante.

Su objetivo no es únicamente encontrar defectos, sino garantizar la estabilidad del 
comportamiento del sistema ante nuevos desarrollos, cambios de configuración 
o correcciones, habilitando prácticas como integración y entrega continua (CI/CD).

A diferencia de las pruebas manuales, la automatización permite:
- Regresión eficiente ante cambios frecuentes
- Ejecución en paralelo en múltiples entornos
- Consistencia y reducción del error humano

---

## 2. Prompt para generar un test automatizado con AI

Actúa como un Senior SDET / QA Automation Lead en un entorno enterprise, alineado 
con estándares ISTQB (Foundation, Agile Testing y Test Automation Engineer).

Contexto:
Existe un archivo Gherkin ya definido llamado "registro_usuario.feature"
que describe de forma completa los escenarios de prueba para un formulario
de registro de usuario. El Feature incluye escenarios positivos y negativos,
validaciones de formato, consistencia de datos, seguridad, usabilidad
y resiliencia.
    
El formulario de registro contiene los siguientes campos obligatorios:
- Nombre completo
- Email
- Número de identificación
- Contraseña
- Confirmación de contraseña
- Botón "Registrarse"

Objetivo principal:
Generar la automatización de pruebas para TODOS los escenarios definidos
en el archivo "registro_usuario.feature", manteniendo trazabilidad exacta
1:1 con cada Scenario y Scenario Outline existente, siguiendo un enfoque
ISTQB risk-based, sin modificar reglas de negocio ni agregar escenarios nuevos.

Alcance de automatización:
- Frontend (UI): validar el comportamiento del usuario, mensajes visibles
  y flujos de navegación.
- Backend (API, si aplica): validar efectos reales del sistema únicamente
  cuando el escenario lo justifique (creación del usuario, duplicidad,
  estados finales).
- No duplicar validaciones entre UI y API.
- Usar validaciones backend solo cuando aporten valor real a la calidad
  y reducción de riesgos.

Stack y arquitectura obligatoria:
- Framework UI: Playwright con TypeScript.
- Arquitectura basada en Page Object Model (POM).
- Separación clara de responsabilidades:
  - Feature (Gherkin)
  - Step Definitions
  - Page Objects
  - Configuración del framework
- El Page Object debe contener únicamente:
  - Selectores
  - Acciones del usuario
- Las validaciones y aserciones deben residir exclusivamente
  en los steps/tests, no en el Page Object.

Lineamientos técnicos obligatorios:
- Uso de selectores estables y resilientes
  (priorizar getByRole, getByLabel, data-testid o accesibilidad).
- Evitar XPaths absolutos, sleeps y timeouts hardcodeados.
- Utilizar mecanismos de espera inteligentes provistos por el framework
  (auto-waiting y sincronización basada en estados reales).
- Aserciones claras, específicas y determinísticas.
- Manejo adecuado de condiciones de carrera
  (ej. múltiples clics en el botón Registrarse).
- No hardcodear datos sensibles ni exponer información confidencial en logs.
- Tests independientes, reproducibles y aptos para ejecución paralela.
- Código compatible con ejecución en pipelines CI/CD.

Cobertura funcional (sin excepción):
- Automatizar exclusivamente los escenarios definidos en el Feature:
  - Registro exitoso
  - Validaciones de campos obligatorios
  - Formatos inválidos
  - Reglas y confirmación de contraseña
  - Datos duplicados
  - Seguridad básica (XSS)
  - Prevención de envíos duplicados
  - Manejo de errores y timeouts
- En escenarios negativos, validar explícitamente que la transacción
  NO se complete ni genere efectos secundarios en el sistema
  (prevención de falsos positivos).

Buenas prácticas ISTQB y calidad enterprise:
- Implementar exclusivamente lo definido en el Gherkin.
- No agregar, omitir ni simplificar escenarios.
- No asumir reglas no explícitas en el Feature.
- Código legible, modular, mantenible y escalable.
- Nombres de tests, métodos y clases profesionales y descriptivos.
- Parametrización correcta de datos cuando aplique
  (Scenario Outline).
- Preparado para repositorios y revisiones de código
  de nivel enterprise.

Formato de entrega:
- Estructura profesional del proyecto.
- Archivos de configuración necesarios.
- Page Objects.
- Step Definitions.
- Tests automatizados completos y trazables.

Restricciones estrictas:
- No incluir explicaciones teóricas.
- No agregar comentarios innecesarios.
- Entregar únicamente el código automatizado y su estructura,
  con calidad de producción y alineado a estándares ISTQB
  y entornos enterprise.

---

## 3. Validación del código generado por IA

### ¿Cómo validarías que el código generado por IA es correcto?

La validación del código generado por inteligencia artificial se realiza aplicando
los mismos principios de calidad definidos por ISTQB que se utilizan para cualquier
otro artefacto de software, asegurando verificación, validación y control de riesgos.

### 1. Validación basada en requerimientos
Se verifica que el código cumpla exactamente con los requerimientos funcionales
y no funcionales definidos, sin introducir comportamientos no solicitados.

Esta validación aplica tanto para:
- Front-end: flujos de usuario, validaciones, accesibilidad y comportamiento visual.
- Back-end: lógica de negocio, contratos de API, reglas y persistencia de datos.

### 2. Revisión estructural y estándares de código
Se revisa el código sin ejecutarlo para asegurar:
- Legibilidad y mantenibilidad.
- Cumplimiento de estándares del proyecto.
- Ausencia de complejidad innecesaria o deuda técnica.

Este paso se alinea con las prácticas de pruebas estáticas definidas por ISTQB.

### 3. Ejecución de pruebas automatizadas y manuales
El código debe ser validado mediante:
- Unit tests para lógica aislada.
- Integration tests para interacción entre componentes.
- UI tests para flujos críticos del usuario.
- Pruebas exploratorias enfocadas en riesgos y escenarios no evidentes.

### 4. Validación de escenarios negativos y edge cases
Se valida el manejo correcto de:
- Datos inválidos o incompletos.
- Errores de red, fallos de servicios y timeouts.
- Estados inesperados o límites del sistema.

### 5. Seguridad y cumplimiento
Se revisa que el código:
- No exponga información sensible.
- No introduzca vulnerabilidades conocidas.
- Cumpla con políticas internas y regulaciones aplicables.

### 6. Validación en entorno representativo
Finalmente, el código se valida en un entorno lo más cercano posible a producción,
con configuraciones y datos realistas, asegurando su comportamiento real en operación.

### Conclusión
El código generado por AI no se considera correcto por defecto.
Debe ser validado bajo los mismos criterios de calidad, riesgo y cobertura definidos
por ISTQB, garantizando confiabilidad tanto en front-end como en back-end.
