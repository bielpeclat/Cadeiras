-- ex 1
/*Considerando apenas as viagens terminadas em setembro de 2025 com tarifa do tipo Economy, mostre os
clientes que realizam viagens com um custo superior a 10€ em veículos da marca Dacia. Ordene os dados
descendentemente pelo nome (name) e data de nascimento (birthDate) do cliente.*/
select distinct
    c.name as "Client Name",
    c.birthdate as BIRTHDATE,
    trunc(months_between(sysdate, c.birthDate)/12) as "Age"
from 
    ride ri,
    rideoption ro,
    driver dr,
    request re,
    client c
where 
    ri.idride = ro.idride
    and ro.iddriver = dr.iddriver
    and ro.idrequest = re.idrequest
    and re.idclient = c.idclient
    and extract(year from ri.enddatetime) = 2025
    and extract(month from ri.enddatetime) = 9
    and upper(ro.faretype) = 'ECONOMY'
    and ro.cost > 10
    and upper(dr.brand) = 'DACIA'
order by 
    1 desc,
    2 desc;


-- ex 2
select 
    dr.iddriver as "Id Driver",
    dr.name as "Name",
    upper(dr.brand) as "Vehicle Brand",
    trunc(sum(ro.cost) * 0.75, 2) as "Earned Value",
    trunc(avg(ro.cost) * 0.75, 2) as "Average Value"
from 
    rideoption ro,
    request re,
    driver dr,
    ride ri
where  
    ro.iddriver = dr.iddriver
    and ro.idrequest = re.idrequest
    and ri.idride = ro.idride
    and ri.enddatetime >= trunc(add_months(sysdate, -12), 'YYYY')
    and ri.enddatetime < trunc(sysdate, 'YYYY')
    and upper(re.addressOrign) LIKE '%COIMBRA'
group by
    dr.iddriver,
    dr.name,
    dr.brand
having 
    count(*) >= 10
order by 
    4 desc, 
    5 desc;








/*            exercicio 3                  */

select 
    cl.name as "Client Name",
    count(*) as NUM_RIDES
from 
    client cl,
    request re,
    rideoption ro,
    ride ri
where   
    cl.idclient = re.idclient
    and re.idrequest = ro.idrequest
    and ro.idride = ri.idride
    and upper(ro.faretype) = 'PREMIUM'
    and ((ri.enddatetime - ri.pickupdatetime) * 24 * 60) > 10
group by 
    cl.name
having 
    count(*) = (
        select max(count(*))
        from 
            client cl2,
            request re2,
            rideoption ro2,
            ride ri2
        where 
            cl2.idclient = re2.idclient
            and re2.idrequest = ro2.idrequest
            and ro2.idride = ri2.idride
            and upper(ro2.faretype) = 'PREMIUM'
            and ((ri2.enddatetime - ri2.pickupdatetime) * 24 * 60) > 10
        group by cl2.name
    );




    




-- ex 4
create table RIDEOPTION (
    idRide Number primary key,
    idRequest Number references REQUEST (idRequest),
    idDriver Number references DRIVER (idDriver),
    rideDateTime Date,
    fareType Varchar(20),
    cost Number check (cost >= 0),
    pickupDateTime Date,
    expectedDuration Number check (expectedDuration >= 0)
);

-- ex 5
update driver d
    set starRating = (
        select avg(ri.numStars)
        from ride ri, rideoption ro
        where ri.idride = ro.idride
        and ro.iddriver = d.iddriver
    )
    where upper(d.type) = 'ELETRIC'
    AND starRating < 2;
