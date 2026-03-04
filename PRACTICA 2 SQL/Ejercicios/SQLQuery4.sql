-- Actualizamos  el  nombre del alumno con el carnet 

UPDATE Alumno
SET NombreCompleto = 'Gerardo Hernández'
WHERE Carnet = 'GH121214';

-- Actualizamos tambien  el carnet del mismo alumno con  (probando ON UPDATE CASCADE)

-- observamos datos 
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;

UPDATE Alumno
SET Carnet = 'GH111214'
WHERE NombreCompleto = 'Gerardo Hernández';

-- Verificamos para ver que también se actualizó en la Inscripcion
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;