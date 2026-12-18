DELIMITER $$

CREATE FUNCTION `calcular_promedio_sub_periodo`(
    `IdPeriodoEvaluacion` INT, 
    `IdEstudiante` INT, 
    `IdParalelo` INT, 
    `IdAsignatura` INT
) RETURNS DECIMAL(10, 4)
    READS SQL DATA
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE IdAporteEvaluacion INT;
    DECLARE PonderacionAporte DECIMAL(10, 4);
    DECLARE promedio_aporte DECIMAL(10, 4) DEFAULT 0;
    DECLARE suma_ponderados_aporte DECIMAL(10, 4) DEFAULT 0;
    
    DECLARE cAportesEvaluacion CURSOR FOR
        SELECT id_aporte_evaluacion, 
               ap_ponderacion 
          FROM sw_aporte_evaluacion
         WHERE id_periodo_evaluacion = IdPeriodoEvaluacion;
         
    DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET done = 1;
    
    OPEN cAportesEvaluacion;
    
    Lazo: LOOP
        FETCH cAportesEvaluacion INTO IdAporteEvaluacion, PonderacionAporte;

        IF done THEN
            CLOSE cAportesEvaluacion;
            LEAVE Lazo;
        END IF;
        
        SET promedio_aporte = calcular_promedio_aporte(IdAporteEvaluacion, IdEstudiante, IdParalelo, IdAsignatura);
        
        SET suma_ponderados_aporte = suma_ponderados_aporte + (promedio_aporte * PonderacionAporte);
    END LOOP Lazo;
    
    RETURN suma_ponderados_aporte;
END$$

DELIMITER ;
