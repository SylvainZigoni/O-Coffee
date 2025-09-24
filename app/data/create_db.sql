DROP TABLE IF EXISTS "coffee";
DROP TABLE IF EXISTS "country";
DROP TABLE IF EXISTS "characteristic";
DROP TABLE IF EXISTS "coffee_characteristic"


CREATE TABLE IF NOT EXISTS "country"(
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS "characteristic"(
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS "coffee" (
    "id" SERIAL PRIMARY KEY,
    "reference" VARCHAR(15) UNIQUE NOT NULL,
    "name" VARCHAR(50) UNIQUE NOT NULL,
    "disponibility" BOOLEAN NOT NULL,
    "price" DECIMAL NOT NULL,
    "description" TEXT NULLABLE,
    "country_id" INT REFERENCES country(id),
    CONSTRAINT fk_country FOREIGN KEY (country_id) REFERENCES country(id)
);

CREATE TABLE IF NOT EXISTS "coffee_characteristic" (
    "id" SERIAL PRIMARY KEY,
    "coffee_id" INT REFERENCES coffee(id),
    "characteristic_id" INT REFERENCES characteristic(id),
    CONSTRAINT fk_coffee FOREIGN KEY (coffee_id) REFERENCES coffee(id),
    CONSTRAINT fk_characteristic FOREIGN KEY (characteristic_id) REFERENCES characteristic(id)
)


INSERT INTO "country" ("name") VALUES
('Italie'),
('Colombie'),
('Éthiopie'),
('Brésil'),
('Guatemala'),
('Kenya'),
('Indonésie'),
('Costa Rica'),
('Vietnam'),
('Tanzanie'),
('Jamaïque'),
('Rwanda'),
('Panama'),
('Pérou'),
('Hawaï'),
('Nicaragua')


INSERT INTO "characteristic"("name") VALUES
('Corsé'),
('Épicé'),
('Acide'),
('Doux'),
('Fruité'),
('Chocolaté')



INSERT INTO coffee (reference, name, description, price, disponibility, country_id) VALUES
('100955890', 'Espresso', 'Café fort et concentré préparé en faisant passer de l''eau chaude à travers du café finement moulu.', 20.99, TRUE, (SELECT country_id FROM country WHERE name = 'Italie')),
('100955894', 'Columbian', 'Café moyennement corsé avec une acidité vive et une saveur riche.', 18.75, TRUE, (SELECT country_id FROM country WHERE name = 'Colombie')),
('105589090', 'Ethiopian Yirgacheffe', 'Réputé pour son arôme floral, son acidité vive et ses notes de saveur citronnée.', 22.50, TRUE, (SELECT country_id FROM country WHERE name = 'Éthiopie')),
('134009550', 'Brazilian Santos', 'Café doux et lisse avec un profil de saveur de noisette.', 17.80, TRUE, (SELECT country_id FROM country WHERE name = 'Brésil')),
('256505890', 'Guatemalan Antigua', 'Café corsé avec des nuances chocolatées et une pointe d''épice.', 21.25, TRUE, (SELECT country_id FROM country WHERE name = 'Guatemala')),
('295432730', 'Kenyan AA', 'Café complexe connu pour son acidité rappelant le vin et ses saveurs fruitées.', 23.70, TRUE, (SELECT country_id FROM country WHERE name = 'Kenya')),
('302932754', 'Sumatra Mandheling', 'Café profond et terreux avec un corps lourd et une faible acidité.', 19.95, TRUE, (SELECT country_id FROM country WHERE name = 'Indonésie')),
('327302954', 'Costa Rican Tarrazu', 'Café vif et net avec une finition propre et une acidité vive.', 24.50, TRUE, (SELECT country_id FROM country WHERE name = 'Costa Rica')),
('549549090', 'Vietnamese Robusta', 'Café audacieux et fort avec une saveur robuste distinctive.', 16.75, TRUE, (SELECT country_id FROM country WHERE name = 'Vietnam')),
('582954954', 'Tanzanian Peaberry', 'Acidité vive avec un profil de saveur rappelant le vin et un corps moyen.', 26.80, TRUE, (SELECT country_id FROM country WHERE name = 'Tanzanie')),
('589100954', 'Jamaican Blue Mountain', 'Reconnu pour sa saveur douce, son acidité vive et son absence d''amertume.', 39.25, TRUE, (SELECT country_id FROM country WHERE name = 'Jamaïque')),
('650753915', 'Rwandan Bourbon', 'Café avec des notes florales prononcées, une acidité vive et un corps moyen.', 21.90, TRUE, (SELECT country_id FROM country WHERE name = 'Rwanda')),
('795501340', 'Panamanian Geisha', 'Café rare aux arômes floraux complexes, une acidité brillante et un profil de saveur distinctif.', 42.00, TRUE, (SELECT country_id FROM country WHERE name = 'Panama')),
('954589100', 'Peruvian Arabica', 'Café équilibré avec des notes de chocolat, une acidité modérée et un corps velouté.', 19.40, FALSE, (SELECT country_id FROM country WHERE name = 'Pérou')),
('958090105', 'Hawaiian Kona', 'Café rare au goût riche, une acidité douce et des nuances subtiles.', 55.75, FALSE, (SELECT country_id FROM country WHERE name = 'Hawaï')),
('691550753', 'Nicaraguan Maragogipe', 'Café avec des notes de fruits, une acidité vive et un corps plein.', 28.60, FALSE, (SELECT country_id FROM country WHERE name = 'Nicaragua'));
