ALTER  PROCEDURE sp_AgendarConsulta
	@id_paciente INT,
	@id_medico INT,
	@id_especialidade INT,
	@data_hora DATETIME,
	@sala VARCHAR(20),
	@valor DECIMAL(10,2)
AS
BEGIN

	IF EXISTS (
		SELECT 1
		FROM Consulta
		WHERE id_medico = @id_medico
		AND data_hora = @data_hora
	)
	BEGIN
		PRINT 'Medico ja possui consulta neste horario';
	END

	ELSE
	BEGIN

		INSERT INTO Consulta(
			id_paciente,
			id_medico,
			id_especialidade,
			data_hora,
			status,
			sala,
			valor
		)
		VALUES(
			@id_paciente,
			@id_medico,
			@id_especialidade,
			@data_hora,
			'AGENDADA',
			@sala,
			@valor
		);

		PRINT 'Consulta agendada com sucesso';

	END

END;

EXEC sp_AgendarConsulta
	@id_paciente = 1,
	@id_medico = 1,
	@id_especialidade = 1,
	@data_hora = '2025-06-20T10:00:00',
	@sala = 'Sala 1',
	@valor = 200.00;


