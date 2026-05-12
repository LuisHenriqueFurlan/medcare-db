CREATE VIEW vw_TotalConsultasMedicos AS
SELECT
	m.nome_completo AS medico,
	COUNT(*) AS total_consultas
FROM Consulta c
JOIN Medico m
	ON c.id_medico = m.id_medico
GROUP BY m.nome_completo;

CREATE VIEW vw_FaturamentoMedicos AS
SELECT
	m.nome_completo AS medico,
	SUM(c.valor) AS faturamento_total
FROM Consulta c
JOIN Medico m
	ON c.id_medico = m.id_medico
WHERE c.status = 'REALIZADA'
GROUP BY m.nome_completo
HAVING SUM(c.valor) > 300;

CREATE VIEW vw_FaturamentoEspecialidades AS
SELECT
	e.nome AS especialidade,
	SUM(c.valor) AS faturamento_total
FROM Consulta c
JOIN Especialidade e
	ON c.id_especialidade = e.id_especialidade
WHERE c.status = 'REALIZADA'
GROUP BY e.nome;

CREATE VIEW vw_ConsultasPorStatus AS
SELECT
	c.status,
	COUNT(*) AS total_consultas
FROM Consulta c
GROUP BY c.status;

CREATE VIEW vw_ConsultasDetalhadas AS
SELECT 
	c.id_consulta,
	p.nome AS paciente,
	m.nome_completo AS medico,
	e.nome AS especialidade,
	c.data_hora,
	c.status,
	c.sala,
	c.valor
FROM Consulta c
JOIN Paciente p
	ON c.id_paciente = p.id_paciente
JOIN Medico m
	ON c.id_medico = m.id_medico
JOIN Especialidade e
	ON c.id_especialidade = e.id_especialidade
WHERE c.status = 'REALIZADA';




SELECT * FROM vw_ConsultasDetalhadas
ORDER BY valor DESC,data_hora DESC;

SELECT * FROM vw_TotalConsultasMedicos;

SELECT *
FROM vw_FaturamentoMedicos
ORDER BY faturamento_total DESC;
	
SELECT *
FROM vw_FaturamentoEspecialidades
ORDER BY faturamento_total DESC;

SELECT *
FROM vw_ConsultasPorStatus
ORDER BY total_consultas DESC;