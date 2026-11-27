-- novembro 3, 10h00

-- ex. 1
SELECT D.NOME, 
    MIN(E.SAL)             AS SAL_MIN,
    ROUND(AVG(E.SAL),2)    AS SAL_MEDIO,
    MAX(E.SAL)             AS SAL_MAX
FROM EMP E
JOIN DEP D ON E.NDEP = D.NDEP
WHERE UPPER(D.NOME) <> 'CONTABILIDADE'
GROUP BY D.NOME
HAVING MIN(E.SAL) >= 800;

-- ex. 2
SELECT COUNT(*)
FROM EMP E
WHERE E.SAL < (
    SELECT AVG(E.SAL)
    FROM EMP E
);

-- ex. 3
SELECT D.NOME, 
       MIN(E.SAL),
       AVG(E.SAL),
       MAX(E.SAL)
FROM EMP E
JOIN DEP D ON E.NDEP = D.NDEP  
GROUP BY D.NOME;

-- ex. 4
SELECT MIN(E.SAL) AS MIN_SAL
FROM EMP E;

-- ex. 5
SELECT E.NOME, E.SAL 
FROM EMP E
WHERE E.SAL = (
    SELECT MAX(E.SAL)
    FROM EMP E
);

-- ex. 6
SELECT E.NOME, E.FUNCAO, E.SAL
FROM EMP E
WHERE E.FUNCAO = ( -- aqui tbm podiamos usar o IN para aceitar varias funcoes de varias ALLEN diferentes
    SELECT E2.FUNCAO
    FROM EMP E2
    WHERE UPPER(E2.NOME) = 'ALLEN'
)
    AND UPPER(E.NOME) <> 'ALLEN';

-- ex. 7
SELECT E.NOME, E.NDEP, E.SAL
FROM EMP E
WHERE (E.NDEP, E.SAL) IN (
    SELECT E2.NDEP, MAX(E2.SAL)
    FROM EMP E2
    GROUP BY E2.NDEP
)
ORDER BY E.NDEP;

-- ex. 8
SELECT E.NOME, E.NDEP, E.SAL
FROM EMP E
WHERE E.SAL > ANY (
    SELECT E2.SAL
    FROM EMP E2
    WHERE E2.NDEP = 20
)
ORDER BY E.SAL DESC;

--Encontre os empregados que ganham mais do que qualquer empregado do departamento de Vendas. Não use a função max. Ordene os salários mostrados por ordem decrescente. (ALL)
-- ex. 9

SELECT E.NOME, E.SAL
FROM EMP E
WHERE E.SAL > ALL (
    SELECT E2.SAL
    FROM EMP E2
    JOIN DEP D2 ON D2.NDEP = E2.NDEP
    WHERE UPPER(D2.NOME) = 'VENDAS'
        AND E2.SAL IS NOT NULL

)
ORDER BY E.SAL DESC;

-- ex. 10
-- Mostre os nomes dos departamentos que têm um salário médio superior ao do departamento 10. (HAVING)

SELECT D.NOME, ROUND(AVG(E.SAL),2) SAL_MEDIO
FROM DEP D
JOIN EMP E ON E.NDEP = D.NDEP
GROUP BY D.NOME
HAVING AVG(E.SAL) > (
    SELECT ROUND(AVG(E2.SAL),2)
    FROM EMP E2
    WHERE E2.NDEP = 10
);

-- ex. 11
-- mostra a media  ->  (   (max + min) / 2   ) entre o salario mais alto e o mais baixo do dep com mais empregados.

-- ex. 12
-- Para a mesma função, quais os empregados que possuem salários igual à média dos salários da sua função? Mostre o nome, função e o nome do departamento a que pertencem.

SELECT E.FUNCAO, E.NOME, E.SAL, D.NOME DEPARTAMENTO
FROM EMP E
JOIN DEP D ON D.NDEP = E.NDEP
WHERE E.SAL = (
    SELECT AVG(E2.SAL)
    FROM EMP E2
    WHERE E2.FUNCAO = E.FUNCAO
);

-- ex. 13
-- Quais os departamentos que possuem gastos com salários de pessoal abaixo da média?

SELECT D.NOME, SUM(E.SAL) AS GASTOS
FROM DEP D
JOIN EMP E ON E.NDEP = D.NDEP
GROUP BY D.NOME
HAVING SUM(E.SAL) < (
    SELECT AVG(SUM(E2.SAL))
    FROM EMP E2
    GROUP BY E2.NDEP
);

-- ex. 14
-- Verifique se existe algum empregado que possui um salário mensal que seja mais de 25% do salário do seu chefe.

SELECT E.NOME, E.SAL SALARIO_EMP, C.SAL SALARIO_CHEFE
FROM EMP E
JOIN EMP C ON E.ENCAR = C.NEMP
WHERE E.SAL > C.SAL*0.25;

-- ex. 15
-- Selecione o número e o nome dos empregados que são encarregados de mais de dois empregados.

select e.nemp, e.nome
from emp e
where e.nemp IN (
    select e2.encar
    from emp e2
    group by e2.encar
    having count(*) > 2
);

-- ex. 16
-- Fazer o mesmo mas a mostrar quantos empregados são geridos por cada encarregado (subconsulta no FROM). Mostre apenas os que gerem menos de 3 empregados.

select e.nemp, e.nome, s.total_geridos
from emp e
join (
    select e2.encar, count(*) as total_geridos
    from emp e2
    where e2.encar is not null
    group by e2.encar
) s on e.nemp = s.encar
where s.total_geridos < 3;




