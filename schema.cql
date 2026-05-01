

CREATE KEYSPACE resto_NY WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE resto_NY;

CREATE TABLE Restaurant (
    id int PRIMARY KEY,
    borough text,
    buildingnum text,
    cuisinetype text,
    name text,
    phone text,
    street text,
    zipcode int
);

CREATE INDEX fk_restaurant_cuisine ON Restaurant (cuisinetype);

CREATE TABLE Inspection (
    idRestaurant int,
    inspectiondate text,
    score int,
    grade text,
    PRIMARY KEY (idRestaurant, inspectiondate)
);

CREATE INDEX fk_inspection_grade ON Inspection (grade);
