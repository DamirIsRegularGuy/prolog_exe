% Европа
country(france, europe).
country(germany, europe).
country(italy, europe).
country(spain, europe).
country(poland, europe).

% Азия
country(china, asia).
country(japan, asia).
country(india, asia).
country(south_korea, asia).
country(indonesia, asia).

% Северная Америка
country(usa, north_america).
country(canada, north_america).
country(mexico, north_america).
country(cuba, north_america).
country(guatemala, north_america).

% Южная Америка
country(brazil, south_america).
country(argentina, south_america).
country(chile, south_america).
country(colombia, south_america).
country(peru, south_america).

% Африка
country(egypt, africa).
country(nigeria, africa).
country(south_africa, africa).
country(kenya, africa).
country(morocco, africa).


% Европа
city(paris, france).
city(lyon, france).
city(nice, france).
city(marseille, france).
city(toulouse, france).

city(berlin, germany).
city(hamburg, germany).
city(munich, germany).
city(cologne, germany).
city(frankfurt, germany).

city(rome, italy).
city(milan, italy).
city(venice, italy).
city(florence, italy).
city(naples, italy).

city(madrid, spain).
city(barcelona, spain).
city(valencia, spain).
city(seville, spain).
city(ibiza, spain).

city(warsaw, poland).
city(krakow, poland).
city(lodz, poland).
city(wroclaw, poland).
city(gdansk, poland).

% Азия
city(beijing, china).
city(shanghai, china).
city(guangzhou, china).
city(shenzhen, china).
city(chengdu, china).

city(tokyo, japan).
city(osaka, japan).
city(nagoya, japan).
city(sapporo, japan).
city(fukuoka, japan).

city(delhi, india).
city(mumbai, india).
city(bangalore, india).
city(kolkata, india).
city(chennai, india).

city(seoul, south_korea).
city(busan, south_korea).
city(daegu, south_korea).
city(incheon, south_korea).
city(gwangju, south_korea).

city(jakarta, indonesia).
city(surabaya, indonesia).
city(bandung, indonesia).
city(medan, indonesia).
city(denpasar, indonesia).

% Северная Америка
city(new_york, usa).
city(los_angeles, usa).
city(chicago, usa).
city(dallas, usa).
city(miami, usa).

city(toronto, canada).
city(montreal, canada).
city(vancouver, canada).
city(ottawa, canada).
city(calgary, canada).

city(mexico_city, mexico).
city(guadalajara, mexico).
city(monterrey, mexico).
city(puebla, mexico).
city(tijuana, mexico).

city(havana, cuba).
city(santiago_de_cuba, cuba).
city(camaguey, cuba).
city(holguin, cuba).
city(santa_clara, cuba).

city(guatemala_city, guatemala).
city(quetzaltenango, guatemala).
city(escuintla, guatemala).
city(villa_nueva, guatemala).
city(puerto_barrios, guatemala).


% Южная Америка
city(sao_paulo, brazil).
city(rio_de_janeiro, brazil).
city(salvador, brazil).
city(brasilia, brazil).
city(fortaleza, brazil).

city(buenos_aires, argentina).
city(cordoba, argentina).
city(rosario, argentina).
city(mendoza, argentina).
city(laplata, argentina).

city(santiago, chile).
city(valparaiso, chile).
city(concepcion, chile).
city(vina_del_mar, chile).
city(antofagasta, chile).

city(bogota, colombia).
city(medellin, colombia).
city(cali, colombia).
city(barranquilla, colombia).
city(cartagena, colombia).

city(lima, peru).
city(arequipa, peru).
city(trujillo, peru).
city(chiclayo, peru).
city(cusco, peru).

% Африка
city(cairo, egypt).
city(alexandria, egypt).
city(giza, egypt).
city(port_said, egypt).
city(luxor, egypt).

city(lagos, nigeria).
city(abuja, nigeria).
city(kano, nigeria).
city(ibadan, nigeria).
city(port_harcourt, nigeria).

city(cape_town, south_africa).
city(johannesburg, south_africa).
city(durban, south_africa).
city(pretoria, south_africa).
city(bloemfontein, south_africa).

city(nairobi, kenya).
city(mombasa, kenya).
city(kisumu, kenya).
city(nakuru, kenya).
city(eldoret, kenya).

city(rabat, morocco).
city(casablanca, morocco).
city(marrakesh, morocco).
city(fes, morocco).
city(tangier, morocco).


find(City, Country, Continent) :-
    nonvar(Continent),
    setof((Ci,Co), (city(Ci,Co), country(Co,Continent)), Pairs),
    member((City,Country), Pairs).

find(City, Country, Continent) :-
    var(City), var(Country), var(Continent),
    setof((Ci,Co,CoT), (city(Ci,Co), country(Co,CoT)), Triples),
    member((City,Country,Continent), Triples).

find(CityArg, CountryArg, ContinentArg) :-
    nonvar(CityArg), CityArg \= no_city,
    city(CityArg, Country),
    country(Country, Continent),
    CountryArg = Country,
    ContinentArg = Continent.

find(City, CountryArg, Continent) :-
    nonvar(CountryArg), CountryArg \= no_country,
    country(CountryArg, Continent),
    ( setof(Ci, city(Ci, CountryArg), Cities) ->
        member(City, Cities)
    ;
        City = _ 
    ).

find(no_city, Country, Continent) :-
    nonvar(Country),                        
    country(Country, Continent).

find(no_city, Country, Continent) :-
    var(Country),
    setof((C,Cont), country(C,Cont), Pairs),
    member((Country,Continent), Pairs).

% find(no_city, no_country, Continent) :-
%     setof(Cont, C^country(C, Cont), Continents),
%     member(Continent, Continents).