-- EliminaMOS el alumno con SU carnet  Y AQUI TAMBIEN (se eliminarán también sus inscripciones)

DELETE FROM Alumno
WHERE Carnet = 'GH111214';

-- AQUI VerificaMOS  que ya no existe en ninguna tabla EL ALUMNO Y LAS INSCRIPCIONES 
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;