/*Considerando os voos realizados no mes passado por avioes do modelo A330, mostre quais os
clientes do Porto, com idade superior a 25 anos, que voaram do aeroporto de Lisboa para o aeroporto de
Frankfurt. Ordene pelo nome do cliente e pela idade. Nota: um cliente pode ter efetuado varios voos, nesse
periodo, entre esses aeroportos.*/

select distinct 
    c.name as "Nome Cliente",
    c.birthDate as "birthDate",
    trunc(months_between(sysdate, c.birthdate)/12) as "Idade"
from
    ticket t,
    flight f,
    aircraft ac,
    client c,
    airport ao,
    airport ad
where
    c.idclient = t.idclient
    and t.idflight = f.idflight
    and f.idaircraft = ac.idaircraft
    and f.idairportorign = ao.idairport
    and f.idairportdestin = ad.idairport
    and f.flightdate >= trunc(add_months(sysdate, -1), 'MM')
    and f.flightdate < trunc(sysdate, 'MM')
    and upper(ac.model) = 'A330'
    and upper(c.address) LIKE '%PORTO'
    and trunc(months_between(sysdate, c.birthdate)/12) > 25
    and (upper(ao.name) LIKE 'LISBOA' OR upper(ao.address) like '%LISBOA')
    and (upper(ad.name) LIKE 'FRANKFURT' OR upper(ad.address) like '%FRANKFURT')
order by
    1,
    3;













/*     exercicio 2        */
select
    f.idflight as "Flight ID",
    f.flightdate as "FlightDate",
    t.ticketclass as "TicketClass",
    count(*) as "Num_Tickets"
from 
    flight f,
    ticket t,
    airport ad
where 
    f.idflight = t.idflight
    and f.idairportdestin = ad.idairport
    and upper(ad.country) = 'ALEMANHA' -- destino = alemanha
    and f.flightdate >= trunc(sysdate, 'IW') + 7
    and f.flightdate < trunc(sysdate, 'IW') + 14
group by 
    t.ticketClass,
    f.idflight,
    f.flightdate
having 
    count(*) >= 5
    or max(t.price) - min(t.price) >= 10
order by    
    4 desc,
    2 asc;





/*               exercicios 3                */


select
    f.idflight as IDFLIGHT,
    to_char(f.flightdate, 'YYYY-MM-DD hh24"H"MI') as FlightDate,
    ac.numseats as NUMSEATS,
    count(*) as NUMTICKETS,
    round((count(*)/ac.numseats - 1) * 100) || '%' as PERCENT_OVERBOOKING
from 
    flight f,
    aircraft ac,
    airport ao,
    ticket t
where   
    f.idaircraft = ac.idaircraft
    and t.idflight = f.idflight
    and f.idairportorign = ao.idairport
    and f.flightdate >= trunc(sysdate, 'DD') + 1
    and f.flightdate < trunc(sysdate, 'DD') + 2
    and upper(ao.name) = 'HEATHROW'
group by
    f.idflight,
    f.flightdate,
    ac.numseats
having 
    count(*)/ac.numseats = (
        select 
            max(count(*)/ac2.numseats)
        from 
            flight f2,
            aircraft ac2,
            airport ao2,
            ticket t2
        where f2.idaircraft = ac2.idaircraft
        and f2.idflight = t2.idflight
        and f2.idairportorign = ao2.idairport
        and f2.flightdate >= trunc(sysdate) + 1
        and f2.flightdate < trunc(sysdate) + 2
        and upper(ao2.name) = 'HEATHROW'
        group by
            f2.idflight, ac2.numseats
    );
    













/* exercicio 4*/

create table FLIGHT (
    idFlight Number primary key,
    idAircraft Number references AIRCRAFT (idAircraft),
    idAirportOrign  Number references AIRPORT (idAirport),
    idAirportDestin  Number references AIRPORT (idAirport),
    flightDate Date,
    distance Number check (distance >= 0),
    duration Number check (duration >= 0)
);






/*          exercicio 5                    */

insert into ticket (idTicket, datePurchase, idClient, idFlight, seatNumber, price, ticketClass)
values (
    SEQ_TICK.nextval,
    sysdate,
    (select idClient
     from client
     where upper(name) = 'JOSE LOPES'),
    (select idFlight
     from flight
     where idAirportOrign = 626
     and flightDate = trunc(sysdate) + 1 + 20/24),
     NULL,
     147,
     'Executive'
);



/*A cliente 'Marta Silva' acabou de comprar um bilhete do tipo 'Economy' por 89 EUR para o voo de depois de amanhã às 14h com partida do aeroporto do Porto (identificador 305) e destino ao aeroporto de Frankfurt (identificador 412). O lugar será atribuído no check-in. Registe esta informação

exemplo de treino do claude*/

insert into TICKET (idTicket, datePurchase, idClient, idFlight, seatNumber, price, ticketClass)
values (
    SEQ_TICK.nextval,
    sysdate,
    (select idclient from client where upper(name) = 'MARTA SILVA'),
    (select idflight from flight 
     where
        idairportorign = 305
        and idairportdestin = 412
        and flightdate = trunc(sysdate) + 2 + 14/24),
    NULL,
    89,
    'Economy'
);

