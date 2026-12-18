DELIMITER $$

DROP FUNCTION IF EXISTS `calcular_promedio_aporte`$$

CREATE FUNCTION `calcular_promedio_aporte`(
    `IdAporteEvaluacion` INT, 
    `IdEstudiante` INT, 
    `IdParalelo` INT, 
    `IdAsignatura` INT
) RETURNS DECIMAL(10, 4)
    READS SQL DATA
    NOT DETERMINISTIC
BEGIN
    DECLARE promedio_aporte DECIMAL(10, 4) DEFAULT 0;

    SELECT IFNULL(AVG(IFNULL(re.re_calificacion, 0)), 0)
      INTO promedio_aporte
      FROM sw_rubrica_evaluacion r
      JOIN sw_asignatura a 
        ON r.id_tipo_asignatura = a.id_tipo_asignatura
      LEFT JOIN sw_rubrica_estudiante re 
        ON re.id_rubrica_personalizada = r.id_rubrica_evaluacion
       AND re.id_estudiante = IdEstudiante
       AND re.id_paralelo = IdParalelo
       AND re.id_asignatura = IdAsignatura
     WHERE a.id_asignatura = IdAsignatura
       AND r.id_aporte_evaluacion = IdAporteEvaluacion;

    RETURN promedio_aporte;
END$$

DELIMITER ;
