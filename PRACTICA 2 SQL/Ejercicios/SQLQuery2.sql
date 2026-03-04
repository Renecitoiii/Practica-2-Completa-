	-- Creamos la Tabla Alumno 

CREATE TABLE Alumno (
    Carnet char(8) NOT NULL,                 -- Carnet del alumno esta seria la (clave primaria)
    NombreCompleto varchar(50),               -- y este seria el Nombre completo del alumno
    CONSTRAINT pk_alumno PRIMARY KEY (Carnet)
);


-- Creamos la Tabla Materia 

CREATE TABLE Materia (
    Codigo char(5) NOT NULL,                  -- este seria el Código de la materia (clave primaria)
    Nombre varchar(30),                        -- Nombre de la materia (único) Aqui se pone q no debe de repetirse en la tabla o datos 
    UV int,                                    
    CONSTRAINT pk_materia PRIMARY KEY (Codigo),
    CONSTRAINT u_nombre UNIQUE (Nombre),        -- No pueden haber dos materias con el mismo nombre (ESTO DEBE DE SER UNICO AL IGUAL Q EL NOMBRE DE LA MATERIA)
    CONSTRAINT ck_uv CHECK (UV >= 2 AND UV <= 5) -- RestriGIMOS  de rango para UV
);


-- Creamos la Tabla Inscripcion esta seria la (clave primaria compuesta)

CREATE TABLE Inscripcion (
    Carnet char(8),                             -- Carnet del alumno
    CodigoMateria char(5),                       -- Código de la materia
    Ciclo char(5),                               -- Ciclo de inscripción
    CONSTRAINT pk_inscripcion PRIMARY KEY (Carnet, CodigoMateria, Ciclo)
    -- Un alumno no puede inscribir la misma materia más de una vez en el mismo ciclo - esta tiene q ser unica en esto 
);


--AQUI LO QUE HAREMOS ES  RelacioNAR  con claves foráneas y opciones en cascada

ALTER TABLE Inscripcion
ADD CONSTRAINT fk_alumno_ins
FOREIGN KEY (Carnet) REFERENCES Alumno(Carnet)
ON UPDATE CASCADE      -- Si cambia el carnet en Alumno, se actualiza en Inscripcion ES BASICAMENTE UN ACTUALIZADOR 
ON DELETE CASCADE;     -- Si se elimina un alumno, se eliminan sus inscripciones - AL ELIMINAR UN ALUMNO SE ELIMINA TODO LO REGISTRADO DE EL 

ALTER TABLE Inscripcion
ADD CONSTRAINT fk_materia_ins
FOREIGN KEY (CodigoMateria) REFERENCES Materia(Codigo)
ON UPDATE CASCADE      -- Si cambia el código de materia, se actualiza en Inscripcion JUNTAMENTE .
ON DELETE CASCADE;     -- AQUI SI  Si se elimina una materia, se eliminan sus inscripcionesm  YA Q POR LOGICA SE DEBE DE ELIMINAR 