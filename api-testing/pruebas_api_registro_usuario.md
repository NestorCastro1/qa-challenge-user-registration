
# API Testing – Registro de Usuario

API ficticia  
POST https://api.bia-energy.test/users

---

## Test 1: Registro de usuario exitoso con datos válidos

### Request
POST {{baseUrl}}/users

Body:

{
  "name": "Juan Pérez",
  "email": "juan@test.com",
  "document": "12345678",
  "password": "Password123"
}

### Status Code Esperado
201 Created

### Validación de Response
- El response contiene un identificador único del usuario (id) y este no es nulo
- El campo email en el response coincide exactamente con el enviado en el request
- El campo document en el response coincide exactamente con el enviado en el request
- El campo password no debe estar presente en el response por razones de seguridad
- El usuario queda registrado correctamente según la respuesta del servicio
- El response cumple con el schema esperado para un usuario registrado
- El response no debe contener campos adicionales no documentados
- La fecha de creación (createdAt) existe y tiene formato válido

---

## Test 2: Registro de usuario - Formato de correo electrónico inválido

### Request  
POST {{baseUrl}}/users

Body:

{
  "name": "Juan Pérez",
  "email": "juan-test.com",
  "document": "12345678",
  "password": "Password123"
}

### Status Code Esperado  
400 Bad Request

### Validación de Response
- El sistema rechaza el registro por formato de correo electrónico inválido
- El response contiene un mensaje de error claro asociado al campo email
- No se crea ningún usuario en el sistema
- El password no debe ser retornado en el response
- El response no debe contener campos adicionales no documentados
- El response cumple con el schema esperado para un error de validación
- El response incluye un código de error interno (ejemplo: VALIDATION_ERROR)

---

## Test 3: Registro de usuario – Campo obligatorio vacío (Contraseña)

### Request  
POST {{baseUrl}}/users

Body:

{
  "name": "Juan Pérez",
  "email": "juan@test.com",
  "document": "87654321",
  "password": ""
}

### Status Code Esperado  
400 Bad Request

### Validación de Response
- El sistema rechaza el registro por campo obligatorio vacío
- El response indica que la contraseña es requerida
- No se crea ningún usuario en el sistema
- No se retorna información sensible en el response
- El response no debe contener campos adicionales no documentados
- El response cumple con el schema esperado para un error de validación
- El response incluye un código de error interno (ej: VALIDATION_ERROR)

---

## 🗂 Organización de Tests en Postman

Los tests serían organizados en Postman utilizando una colección dedicada para el módulo de Registro de Usuarios.

### Estructura de la colección

- Collection: User Registration API
  - Folder: Success Cases
    - User Registration Success
  - Folder: Validation Errors
    - Invalid Email Format
    - Empty Required Field
  - Folder: Security & Data Integrity
    - Duplicate User
    - Invalid Input Handling

### Buenas prácticas aplicadas

- Uso de variables de entorno para:
  - Base URL (`{{baseUrl}}`)
  - Emails dinámicos cuando sea necesario
- Validaciones de status code y response realizadas en la pestaña Tests
- Separación clara entre escenarios exitosos y fallidos
- Requests reutilizables y fáciles de mantener

Esta organización permite escalar la suite de pruebas, mejorar la mantenibilidad y facilitar la ejecución tanto manual como automatizada.
