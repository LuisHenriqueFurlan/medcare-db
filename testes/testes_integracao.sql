USE medcaredb;

-- =====================================================
-- TESTE 1 - VERIFICAR CONSULTA
-- =====================================================

SELECT
    id_consulta,
    status
FROM Consulta
WHERE id_consulta = 20;


-- =====================================================
-- TESTE 2 - VER ESTOQUE ANTES
-- =====================================================

SELECT
    id_produto,
    nome_produto,
    estoque_atual
FROM db_estoque08.produtos
WHERE id_produto IN (7,12,15);


-- =====================================================
-- TESTE 3 - LIMPAR TESTES ANTERIORES
-- =====================================================

UPDATE Consulta
SET status='AGENDADA'
WHERE id_consulta=20;

DELETE FROM Pagamentos
WHERE id_consulta=20;

DELETE FROM db_estoque08.saida_estoque
WHERE id_produto IN (7,12,15);


-- =====================================================
-- TESTE 4 - DISPARAR INTEGRAÇÃO
-- =====================================================

UPDATE Consulta
SET status='REALIZADA'
WHERE id_consulta=20;


-- =====================================================
-- TESTE 5 - VERIFICAR PAGAMENTO GERADO
-- =====================================================

SELECT
    id_pagamento,
    id_consulta,
    valor_original,
    valor_pago,
    status,
    forma_pagamento
FROM Pagamentos
WHERE id_consulta=20;


-- =====================================================
-- TESTE 6 - VERIFICAR SAÍDAS GERADAS
-- =====================================================

SELECT
    id_saida,
    quantidade,
    id_produto,
    data_saida
FROM db_estoque08.saida_estoque
ORDER BY id_saida DESC
LIMIT 10;


-- =====================================================
-- TESTE 7 - VERIFICAR ESTOQUE APÓS INTEGRAÇÃO
-- =====================================================

SELECT
    id_produto,
    nome_produto,
    estoque_atual
FROM db_estoque08.produtos
WHERE id_produto IN (7,12,15);


-- =====================================================
-- TESTE 8 - CONSULTAR RELAÇÃO CONSULTA-PRODUTO
-- =====================================================

SELECT *
FROM ConsultaProduto
WHERE id_consulta=20;