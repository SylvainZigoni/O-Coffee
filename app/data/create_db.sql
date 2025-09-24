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
    "name" VARCHAR(50) UNIQUE NOT NULL,
    "disponibility" BOOLEAN NOT NULL,
    "price" DECIMAL NOT NULL,
    "description" TEXT NULLABLE,
    "country_id" INT REFERENCES country(id),
    "characteristic_id" INT REFERENCES characteristic(id),
);

INSERT INTO "country" ("id", "name") VALUES
(1, 'Italie'),
(2, 'Colombie'),
(3, 'Éthiopie'),
(4, 'Brésil'),
(5, 'Guatemala'),
(6, 'Kenya'),
(7, 'Indonésie'),
(8, 'Costa Rica'),
(9, 'Vietnam'),
(10, 'Tanzanie'),
(11, 'Jamaïque'),
(12, 'Rwanda'),
(13, 'Panama'),
(14, 'Pérou'),
(15, 'Hawaï'),
(16, 'Nicaragua')

SELECT setval ('country_id_seq', SELECT MAX(id) FROM "country");




INSERT INTO "characteristic"("id", "name") VALUES
(1,'Corsé'),
(2,'Épicé'),
(3,'Acide'),
(4,'Doux'),
(5,'Fruité'),
(6,'Chocolaté')







INSERT INTO "coffee" ("id", "name", "disponibility", "price", "description", "country_id", "characteristic_id")
('100955890', 'Espresso', 'true', 20.99, 'Café fort et concentré préparé en faisant passer de l\'eau chaude à travers du café finement moulu.', 'Italie', 1, 2),
('100955894', 'Columbian', 'true', 18.75, 'Café moyennement corsé avec une acidité vive et une saveur riche.', 2, 3),
('105589090', 'Ethiopian Yirgacheffe', 'true', 22.50, 'Réputé pour son arôme floral, son acidité vive et ses notes de saveur citronnée.', 3, 4, 5),
('134009550', 'Brazilian Santos', 'true', 17.80, 'Café doux et lisse avec un profil de saveur de noisette.', 4, 4),
('256505890', 'Guatemalan Antigua', 'true', 21.25, 'Café corsé avec des nuances chocolatées et une pointe d\'épice.', 5, 1),
('295432730', 'Kenyan AA', 'true', 23.70, 'Café complexe connu pour son acidité rappelant le vin et ses saveurs fruitées.', 6, 4, 3),
('302932754', 'Sumatra Mandheling', 'true', 19.95, 'Café profond et terreux avec un corps lourd et une faible acidité.', 7, 1),
('327302954', 'Costa Rican Tarrazu', 'true', 24.50, 'Café vif et net avec une finition propre et une acidité vive.', 8, 3),
('549549090', 'Vietnamese Robusta', 'true', 16.75, 'Café audacieux et fort avec une saveur robuste distinctive.', 9, 2),
('582954954', 'Tanzanian Peaberry', 'true', 26.80, 'Acidité vive avec un profil de saveur rappelant le vin et un corps moyen.', 10, 5, 1),
('589100954', 'Jamaican Blue Mountain', 'true', 39.25, 'Reconnu pour sa saveur douce, son acidité vive et son absence d\'amertume.', 11, 4),
('650753915', 'Rwandan Bourbon', 'true', 21.90, 'Café avec des notes florales prononcées, une acidité vive et un corps moyen.', 12, 5),
('795501340', 'Panamanian Geisha', 'true', 42.00, 'Café rare aux arômes floraux complexes, une acidité brillante et un profil de saveur distinctif.', 13, 5),
('954589100', 'Peruvian Arabica', 'false', 19.40, 'Café équilibré avec des notes de chocolat, une acidité modérée et un corps velouté.', 14, 1, 6),
('958090105', 'Hawaiian Kona', 'false', 55.75, 'Café rare au goût riche, une acidité douce et des nuances subtiles.', 15, 4),
('691550753', 'Nicaraguan Maragogipe', 'false', 28.60, 'Café avec des notes de fruits, une acidité vive et un corps plein.', 16, 1, 5)

