DROP TABLE IF EXISTS "coffee";
DROP TABLE IF EXISTS "country";
DROP TABLE IF EXISTS "characteristic";
DROP TABLE IF EXISTS "coffee_characteristic";


CREATE TABLE 
    "country"(
        "id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        "name" VARCHAR(50) NOT NULL UNIQUE
    );


CREATE TABLE 
    "characteristic"(
        "id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        "name" VARCHAR(50) NOT NULL UNIQUE
    );


CREATE TABLE 
    "coffee" (
        "id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        "reference" VARCHAR(9) UNIQUE NOT NULL,
        "name" VARCHAR(50) UNIQUE NOT NULL,
        "disponibility" BOOLEAN NOT NULL,
        "price" DECIMAL NOT NULL,
        "description" TEXT,
        "country_id" INT REFERENCES "country"("id")
    );

CREATE TABLE 
    "coffee_characteristic" (
        "id" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        "coffee_id" INT REFERENCES "coffee"("id"),
        "characteristic_id" INT REFERENCES "characteristic"("id")
    );