-- Crear la base de datos y las tablas

CREATE SCHEMA IF NOT EXISTS `inscripcionesCursos` DEFAULT CHARACTER SET utf8;
USE `inscripcionesCursos`;

CREATE TABLE IF NOT EXISTS `estudiantes` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `edad` INT NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `cursos` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `duracion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `inscripciones` (
  `id_estudiante` INT NOT NULL,
  `id_curso` INT NOT NULL,
  PRIMARY KEY (`id_estudiante`, `id_curso`),
  FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id`),
  FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id`))
ENGINE = InnoDB;

-- Insertar 5 estudiantes

INSERT INTO `estudiantes` (`nombre`, `edad`) VALUES
  ('Camila Rojas', 22),
  ('Andrés Fuentes', 25),
  ('Valentina Díaz', 20),
  ('Sebastián Morales', 23),
  ('Francisca Vera', 21);

-- Insertar 4 cursos

INSERT INTO `cursos` (`nombre`, `duracion`) VALUES
  ('Desarrollo Web', '3 meses'),
  ('Base de Datos', '2 meses'),
  ('Programación en Python', '4 meses'),
  ('Diseño UX/UI', '3 meses');

-- Asociar 4 estudiantes a al menos 2 cursos cada uno

INSERT INTO `inscripciones` (`id_estudiante`, `id_curso`) VALUES
  (1, 1),
  (1, 2),
  (2, 1),
  (2, 3),
  (3, 2),
  (3, 4),
  (4, 3),
  (4, 4);

-- Mostrar todos los estudiantes y sus respectivos cursos

SELECT e.id, e.nombre AS estudiante, e.edad, c.nombre AS curso, c.duracion
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id;

-- Mostrar estudiantes inscritos en un curso especifico (por nombre del curso)

SELECT e.id, e.nombre AS estudiante, e.edad
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id
WHERE c.nombre = 'Desarrollo Web';

-- Mostrar los cursos de un estudiante especifico (por nombre del estudiante)

SELECT c.id, c.nombre AS curso, c.duracion
FROM cursos c
INNER JOIN inscripciones i ON c.id = i.id_curso
INNER JOIN estudiantes e ON i.id_estudiante = e.id
WHERE e.nombre = 'Camila Rojas';

-- Contar estudiantes inscritos en cada curso

SELECT c.nombre AS curso, COUNT(i.id_estudiante) AS estudiantes_inscritos
FROM cursos c
INNER JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre;

-- Encontrar estudiantes que no estan inscritos en ningun curso

SELECT e.id, e.nombre, e.edad
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;
