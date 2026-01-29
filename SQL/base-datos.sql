-- Actividad 1: Buscar un usuario por email
SELECT
  id,
  name,
  email,
  document,
  created_at
FROM users
WHERE email = 'juan@test.com';

--

-- Actividad 2: Contar cuántos usuarios se registraron hoy
SELECT
  COUNT(*) AS total_users_today
FROM users
WHERE DATE(created_at) = CURRENT_DATE;

-- Nota:
-- En bases de datos grandes, se recomienda evitar el uso de funciones
-- sobre columnas indexadas (como DATE(created_at)), ya que pueden afectar el rendimiento,
-- por lo que este tipo de validaciones deben evaluarse según el contexto.
--

-- 🧩 Actividad 3: ¿Por qué es importante que QA conozca SQL?
--
-- Es importante que QA conozca SQL porque permite validar directamente
-- la integridad de los datos, confirmar que las operaciones del sistema
-- impactan correctamente la base de datos y detectar inconsistencias
-- que no siempre son visibles desde la interfaz o la API.
--
-- El conocimiento de SQL mejora la calidad de las pruebas, acelera la
-- identificación de defectos y facilita la comunicación técnica con
-- desarrollo y backend.