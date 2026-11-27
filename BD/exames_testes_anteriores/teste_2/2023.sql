-- ex 1 -> 6m
select distinct
    e.nome as "Nome da Embarcacao",
    t.nome as "Nome do Terminal",
    e.nDecks as "Num de Decks"
from    
    terminal t,
    embarcacao e,
    cruzeiro c,
    atracagem a
where t.idTerminal = a.idTerminal
    and a.idcruzeiro = c.idcruzeiro
    and c.idembarcacao = e.idembarcacao
    and upper(e.classe) = 'MEGA'
    and extract(month from a.data) = 7
    and a.data >= trunc(add_months(sysdate, -12), 'YYYY')
    and a.data < trunc(sysdate, 'YYYY')
    and upper(t.cidade) = 'BARCELONA'
order by
    e.nDecks desc,
    e.nome;


-- ex 2 -> 7m30s
select
     e.classe as "Tipo de Embarcacao",
     t.cidade as "Cidade Partida",
     sum(z.NumPassageiros) as "Num total de passageiros"
from    
    embarcacao e,
    cruzeiro c,
    terminal t,
    zarpa z
where 
    t.idterminal = z.idterminal
    and z.idcruzeiro = c.idcruzeiro
    and c.idembarcacao = e.idembarcacao
    and extract(year from z.data) = extract(year from sysdate)
group by
    e.classe,
    t.cidade
order by 
    3 desc;





-- ex 3 -> 12m
select 
    e.nome as "Nome da Embarcacao",
    to_char(z.data, 'DD.MM.YYYY') as "Data de partida",
    (z.numpassageiros + z.numtripulantes) as "Num pessoas a bordo"
from 
    terminal t,
    zarpa z,
    cruzeiro c,
    embarcacao e
where   
    t.idterminal = z.idterminal
    and z.idcruzeiro = c.idcruzeiro
    and c.idembarcacao = e.idembarcacao
    and upper(t.cidade) LIKE '%LISBOA'
    and z.data = (
        select min(z2.data)
        from zarpa z2, cruzeiro c2, embarcacao e2, terminal t2
        where t2.idterminal = z2.idterminal
        and z2.idcruzeiro = c2.idcruzeiro
        and c2.idembarcacao = e2.idembarcacao
        and e2.idembarcacao = e.idembarcacao
        and upper(t2.cidade) LIKE '%LISBOA'
    )
order by 
    z.data desc;















-- ex 4 -> 2m44s
create table ZARPA (
    idZarpagem Number primary key,
    data Date,
    NumPassageiros Number check (NumPassageiros >= 0),
    numTripulantes Number check (numTripulantes >= 0),
    idTerminal Number references Terminal (idTerminal),
    idCruzeiro Number references Cruzeiro (idCruzeiro)
);

-- ex 5 -> 6m
insert into Atracagem (idAtracagem, data, observacoes, idTerminal, idCruzeiro)
values (
    5773,
    sysdate,
    NULL,
    (select idTerminal from Terminal where upper(nome) = 'TERMINAL 4' 
        and upper(cidade) = 'BARCELONA'),
    (
        select 
            c.idCruzeiro
        from
            cruzeiro c, embarcacao e
        where 
            c.idembarcacao = e.idembarcacao
            and upper(e.nome) = 'LIBERTY OF THE SEAS'
            and sysdate between c.datainicioprevisto and c.datafimprevisto
    )  
);