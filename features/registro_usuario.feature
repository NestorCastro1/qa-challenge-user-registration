Feature: Registro de usuario
  Como usuario nuevo
  Quiero registrarme en la plataforma
  Para poder acceder a los servicios del sistema

  Background:
    Given el usuario se encuentra en la página de registro de usuario

  # ---------------- ESCENARIOS POSITIVOS ----------------

  @positivo @smoke
  Scenario: Registro exitoso con todos los datos válidos
    When el usuario ingresa un nombre completo válido
    And ingresa un correo electrónico válido
    And ingresa un número de identificación válido
    And ingresa una contraseña válida
    And confirma la contraseña correctamente
    And hace clic en el botón Registrarse
    Then el sistema debe mostrar un mensaje de registro exitoso
    And el usuario debe ser redirigido a la pantalla de inicio

  @positivo @limites
  Scenario: Registro exitoso con valores en los límites permitidos
    When el usuario ingresa un nombre completo válido dentro del límite máximo permitido
    And ingresa un correo electrónico válido
    And ingresa un número de identificación válido en el límite permitido
    And ingresa una contraseña válida que cumple las reglas de seguridad
    And confirma la contraseña correctamente
    And hace clic en el botón Registrarse
    Then el sistema debe completar el registro exitosamente
    And no debe truncar ni alterar la información ingresada

  # ---------------- VALIDACIONES DE FORMATO ----------------

  @negativo @validacion
  Scenario Outline: Mostrar mensajes de error por datos inválidos en el formulario
    When el usuario ingresa "<valor>" en el campo "<campo>"
    And completa los demás campos con datos válidos
    And hace clic en el botón Registrarse
    Then el sistema debe mostrar el mensaje "<mensaje>"
    And el registro no debe ser procesado

    Examples:
      | campo                    | valor            | mensaje                                                        |
      | Nombre completo          |                  | El nombre completo es obligatorio                             |
      | Nombre completo          | Usuario             | El nombre completo debe incluir nombre y apellido             |
      | Nombre completo          | Usuari0 D03         | El nombre completo solo puede contener letras                 |
      | Nombre completo          | Usuario@Usuario       | El nombre completo no puede contener caracteres especiales    |
      | Email                    | usuario@@dom.com | Formato de email inválido                                     |
      | Email                    | usuario.dom.com  | El email debe contener @                                      |
      | Email                    | ..@dominio.com   | El email no puede iniciar con punto                           |
      | Email                    | usuario@.com     | Dominio de email inválido                                     |
      | Número de identificación |                  | El número de identificación es obligatorio                    |
      | Número de identificación | -99999           | El número debe ser positivo                                   |
      | Número de identificación | ABC1234          | Solo se permiten números                                      |
      | Número de identificación | 1234567890123456 | El número de identificación excede la longitud permitida      |
      | Contraseña               | 1234567          | La contraseña debe tener al menos 8 caracteres                |
      | Contraseña               | 12345678         | La contraseña no puede contener solo números                  |
      | Contraseña               | password         | La contraseña debe incluir al menos una mayúscula y un número |
      | Contraseña               | Password         | La contraseña debe incluir al menos un número                 |
      | Contraseña               | Password1        | La contraseña debe incluir al menos un símbolo                |
      | Confirmación de contraseña | 12345678       | Las contraseñas no coinciden                                  |

  # ---------------- CONSISTENCIA DE DATOS ----------------

  @negativo @datos
  Scenario: Registro con datos existentes en el sistema
    When el usuario ingresa un correo electrónico ya registrado
    And ingresa un número de identificación ya registrado
    And completa los demás campos con datos válidos
    And hace clic en el botón Registrarse
    Then el sistema debe mostrar un mensaje indicando que los datos ya existen
    And el registro no debe ser procesado

  @negativo @datos
  Scenario: Error cuando las contraseñas no coinciden
    When el usuario ingresa una contraseña válida
    And confirma una contraseña diferente
    And hace clic en el botón Registrarse
    Then el sistema debe mostrar el mensaje "Las contraseñas no coinciden"
    And el registro no debe ser procesado

  # ---------------- SEGURIDAD ----------------

  @negativo @seguridad
  Scenario: Prevención de inyección de scripts (XSS) en el campo nombre completo
    When el usuario ingresa código malicioso en el campo nombre completo
    And completa los demás campos con datos válidos
    And hace clic en el botón Registrarse
    Then el sistema debe rechazar la entrada por razones de seguridad
    And el registro no debe ser procesado

  @negativo @seguridad
  Scenario: Prevención de registros duplicados por múltiples clics en el botón Registrarse
    When el usuario hace múltiples clics consecutivos en el botón Registrarse
    Then el sistema debe procesar una sola solicitud de registro
    And no debe crear registros duplicados

  # ---------------- USABILIDAD ----------------

  @negativo @usabilidad
  Scenario: Envío del formulario con campos obligatorios incompletos
    When el usuario deja campos obligatorios sin diligenciar
    And hace clic en el botón Registrarse
    Then el sistema debe mostrar un mensaje indicando cuáles campos son obligatorios
    And el registro no debe ser procesado

  @negativo @usabilidad
  Scenario: Prevención de pérdida de datos al refrescar la página
    When el usuario completa parcialmente el formulario de registro
    And refresca la página accidentalmente
    Then el sistema debe advertir sobre la posible pérdida de información según la decisión de experiencia de usuario

  # ---------------- RESILIENCIA ----------------

  @negativo @resilencia
  Scenario: Manejo de tiempo de espera excedido durante el registro
    When el usuario completa todos los campos con datos válidos
    And hace clic en el botón Registrarse
    And el sistema excede el tiempo máximo de respuesta
    Then el sistema debe mostrar un mensaje indicando que la operación está tardando más de lo esperado
    And el registro no debe completarse