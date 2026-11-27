-- gabriel peclat

-- ex 3
-- Qual o(s) ultimo(s)s livro(s) adquirido(s) por cada cliente da localidade de Moura. Ordene pelo nome do cliente, e o titulo.

SELECT CLI.NOME, LI.TITULO, CLI.MORADA, V.DATA_VENDA
FROM LIVROS LI, CLIENTES CLI, CONTEM CO, VENDAS V
WHERE LI.CODIGO_LIVRO = CO.CODIGO_LIVRO
   AND CO.CODIGO_VENDA = V.CODIGO_VENDA
   AND V.CODIGO_CLIENTE = CLI.CODIGO_CLIENTE
   AND UPPER(CLI.MORADA) LIKE '%MOURA'
   AND V.DATA_VENDA = (
    SELECT MAX(V2.DATA_VENDA)
    FROM VENDAS V2
    WHERE V2.CODIGO_CLIENTE = CLI.CODIGO_CLIENTE
   )
ORDER BY CLI.NOME, LI.TITULO;

-- ex 4
-- Para o autor que escreveu o livro mais barato editado pela editora ‘LEYA’, mostre o nome do autor, o nome do título, quantos livros escreveu para essa editora e a totalidade de livros por ele escritos.

SELECT A.NOME, LI.TITULO, COUNT(*), LI.EDITORA
FROM AUTORES A, LIVROS LI
WHERE A.CODIGO_AUTOR = LI.CODIGO_AUTOR
    AND LI.CODIGO_EDITORA = (
            SELECT DISTINCT E.NOME
            FROM EDITORAS E
            WHERE UPPER(E.NOME) LIKE 'LEYA'
    )
    AND LI.PRECO_TABELA = (
            SELECT MIN(LI2.PRECO_TABELA
            FROM LIVROS LI2
            WHERE LI2.CODIGO_LIVRO = LI.CODIGO_LIVRO
        )
    )
