exec naluno(2025140643);

-- ex. 3
-- Para cada loja que vendeu livros de autores de coimbra mostre a quantidade de livros que vendeu, o preço médio de venda e de quantos géneros distintos eram esses livros. Exclua as lojas que apresentem um número de livros vendidos inferior a 10 unidades vendidas. Ordene pelo nome da loja e descendente pelo número de livros vendidos.

SELECT L.NOME
       SUM(C.QUANTIDADE),
       ROUND(AVG(C.PRECO_UNITARIO), 2),
       COUNT(DISTINCT LI.GENERO)
FROM LOJAS L
       JOIN VENDAS V ON V.CODIGO_LOJA = L.CODIGO_LOJA
       JOIN CONTEM C ON C.CODIGO_VENDA = V.CODIGO_VENDA
       JOIN LIVROS LI ON LI.CODIGO_LIVRO = C.CODIGO_LIVRO
       JOIN AUTORES A ON A.CODIGO_AUTOR = LI.CODIGO_AUTOR
WHERE UPPER(A.MORADA) LIKE '%COIMBRA'
GROUP BY L.NOME0
HAVING SUM(C.QUANTIDADE) >= 10
ORDER BY L.NOME, 
         SUM(C.QUANTIDADE) DESC;


-- ex. 4
-- Mostre a quantidade de livros vendidos a clientes do Barreiro por faixa etária (0X - 0..9, 1X - 10..19, 2X - 20..29,...).Para cada faixa etária mostre a quantidade de livros vendidos, o número de vendas e de quantos clientes distintos compraram. Exclua as faixas etárias com apenas 1 venda. Ordene pela faixa etária.

SELECT TRUNC(CL.IDADE/10) || 'X',
       SUM(V.NUM_TOTAL_LIVROS)
       COUNT(V.CODIGO_VENDA),
       COUNT(DISTINCT V.CODIGO_CLIENTE)
FROM CLIENTES CL
JOIN VENDAS V ON V.CODIGO_CLIENTE = CL.CODIGO_CLIENTE
WHERE UPPER(CL.MORADA) LIKE '%BARREIRO'
GROUP BY TRUNC(CL.IDADE/10)
HAVING COUNT(V.CODIGO_VENDA) > 1
ORDER BY TRUNC(CL.IDADE/10)