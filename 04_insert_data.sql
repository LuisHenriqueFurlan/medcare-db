INSERT INTO Convenio(nome,percentual_cobertura,validade_contrato,ativo)
VALUES 
('Unimed', 80.00, '2026-12-31', 1),
('Amil', 70.00, '2025-08-15', 1),
('SulAmerica', 90.00, '2027-03-20', 1);

INSERT INTO Especialidade(nome) VALUES 
('Cardiologia'),
('Clinica Geral'),
('Ortopedia'),
('Dermatologia');

INSERT INTO Medico(crm, nome_completo, telefone, email, ativo) 
VALUES 
('CRM12345', 'Dr. João Silva', '11987654321', 'joao.silva@medcare.com', 1),
('CRM23456', 'Dra. Ana Souza', '11976543210', 'ana.souza@medcare.com', 1),
('CRM34567', 'Dr. Carlos Lima', '11965432109', 'carlos.lima@medcare.com', 1),
('CRM45678', 'Dra. Fernanda Rocha', '11954321098', 'fernanda.rocha@medcare.com', 1),
('CRM56789', 'Dr. Pedro Alves', '11943210987', 'pedro.alves@medcare.com', 1);

INSERT INTO MedicoEspecialidade(id_medico,id_especialidade) 
VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 1),
(5, 2),
(2, 2),
(3, 2),
(4, 4);

INSERT INTO PACIENTE(nome, cpf, data_nascimento, telefone, email, endereco, id_convenio)
VALUES
('Luis Henrique', '12345678901', '2005-03-15', '11999990001', 'luis@gmail.com', 'Rua A, 123', 1),
('Ana Clara', '12345678902', '1998-07-22', '11999990002', 'ana@gmail.com', 'Rua B, 456', 2),
('Carlos Eduardo', '12345678903', '1985-11-10', '11999990003', 'carlos@gmail.com', 'Rua C, 789', 3),
('Fernanda Lima', '12345678904', '1992-01-05', '11999990004', 'fernanda@gmail.com', 'Rua D, 321', NULL),
('Pedro Souza', '12345678905', '2000-09-18', '11999990005', 'pedro@gmail.com', 'Rua E, 654', 1),
('Juliana Rocha', '12345678906', '1995-04-30', '11999990006', 'juliana@gmail.com', 'Rua F, 987', 2),
('Marcos Silva', '12345678907', '1988-12-12', '11999990007', 'marcos@gmail.com', 'Rua G, 147', NULL),
('Camila Alves', '12345678908', '1999-06-25', '11999990008', 'camila@gmail.com', 'Rua H, 258', 3),
('Rafael Costa', '12345678909', '1983-02-14', '11999990009', 'rafael@gmail.com', 'Rua I, 369', NULL),
('Beatriz Santos', '12345678910', '2001-10-08', '11999990010', 'beatriz@gmail.com', 'Rua J, 159', 1);

INSERT INTO Consulta(id_paciente,id_medico,id_especialidade,data_hora,status,sala,valor)
VALUES
(1, 1, 1, '2025-06-10T09:00:00', 'AGENDADA', 'Sala 1', 200.00),
(2, 1, 2, '2025-06-10T10:00:00', 'REALIZADA', 'Sala 1', 150.00),
(3, 2, 3, '2025-06-10T09:00:00', 'AGENDADA', 'Sala 2', 180.00),
(4, 3, 4, '2025-06-10T11:00:00', 'CANCELADA', 'Sala 3', 220.00),
(5, 4, 1, '2025-06-10T12:00:00', 'REALIZADA', 'Sala 2', 160.00),

(6, 5, 2, '2025-06-11T08:00:00', 'AGENDADA', 'Sala 1', 150.00),
(7, 1, 1, '2025-06-11T09:00:00', 'REALIZADA', 'Sala 1', 200.00),
(8, 2, 3, '2025-06-11T10:00:00', 'REALIZADA', 'Sala 2', 180.00),
(9, 3, 4, '2025-06-11T11:00:00', 'AGENDADA', 'Sala 3', 220.00),
(10, 4, 1, '2025-06-11T12:00:00', 'CANCELADA', 'Sala 2', 160.00),

(1, 5, 2, '2025-06-12T08:00:00', 'REALIZADA', 'Sala 1', 150.00),
(2, 1, 2, '2025-06-12T09:00:00', 'AGENDADA', 'Sala 1', 150.00),
(3, 2, 3, '2025-06-12T10:00:00', 'REALIZADA', 'Sala 2', 180.00),
(4, 3, 4, '2025-06-12T11:00:00', 'REALIZADA', 'Sala 3', 220.00),
(5, 4, 1, '2025-06-12T12:00:00', 'AGENDADA', 'Sala 2', 160.00),

(6, 5, 2, '2025-06-13T08:00:00', 'CANCELADA', 'Sala 1', 150.00),
(7, 1, 1, '2025-06-13T09:00:00', 'REALIZADA', 'Sala 1', 200.00),
(8, 2, 3, '2025-06-13T10:00:00', 'AGENDADA', 'Sala 2', 180.00),
(9, 3, 4, '2025-06-13T11:00:00', 'REALIZADA', 'Sala 3', 220.00),
(10, 4, 1, '2025-06-13T12:00:00', 'REALIZADA', 'Sala 2', 160.00);