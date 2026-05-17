ALTER TRIGGER tr_FaturarConsulta
ON Consulta
AFTER UPDATE
AS
BEGIN

	IF EXISTS (
		SELECT 1
		FROM INSERTED i
		JOIN DELETED d
			ON i.id_consulta = d.id_consulta
		WHERE d.status <> 'REALIZADA'
		AND i.status = 'REALIZADA'
	)
	BEGIN
		INSERT INTO Pagamentos(
			id_consulta,
			valor_original,
			valor_pago,
			status,
			forma_pagamento,
			data_pagamento
		)

		SELECT
			i.id_consulta,
			i.valor,
			i.valor - (
				i.valor * (c.percentual_cobertura / 100)
			),
			'PENDENTE',
			'CONVENIO',
			GETDATE()


		FROM INSERTED i
		JOIN Paciente p
			ON i.id_paciente = p.id_paciente
		JOIN Convenio c
			ON p.id_convenio = c.id_convenio
	END
END;



UPDATE Consulta
SET status = 'REALIZADA'
WHERE id_consulta = 22;

SELECT
	id_consulta,
	status
FROM Consulta;

SELECT * FROM Pagamentos;