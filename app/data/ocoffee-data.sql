-- Inserer les pays dans la table "country"
INSERT INTO "country" (name) VALUES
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
('Nicaragua');

-- Inserer les propriétés dans la table "characteristic"
INSERT INTO "characteristic"(name) VALUES
('Corsé'),
('Épicé'),
('Acide'),
('Doux'),
('Fruité'),
('Chocolaté');


-- Inserer les cafés dans la table "coffee"
INSERT INTO coffee (reference, name, description, price, disponibility, country_id) VALUES
('100955890', 'Espresso', 'Café fort et concentré préparé en faisant passer de l''eau chaude à travers du café finement moulu.', 20.99, TRUE, (SELECT id FROM country WHERE name = 'Italie')),
('100955894', 'Columbian', 'Café moyennement corsé avec une acidité vive et une saveur riche.', 18.75, TRUE, (SELECT id FROM country WHERE name = 'Colombie')),
('105589090', 'Ethiopian Yirgacheffe', 'Réputé pour son arôme floral, son acidité vive et ses notes de saveur citronnée.', 22.50, TRUE, (SELECT id FROM country WHERE name = 'Éthiopie')),
('134009550', 'Brazilian Santos', 'Café doux et lisse avec un profil de saveur de noisette.', 17.80, TRUE, (SELECT id FROM country WHERE name = 'Brésil')),
('256505890', 'Guatemalan Antigua', 'Café corsé avec des nuances chocolatées et une pointe d''épice.', 21.25, TRUE, (SELECT id FROM country WHERE name = 'Guatemala')),
('295432730', 'Kenyan AA', 'Café complexe connu pour son acidité rappelant le vin et ses saveurs fruitées.', 23.70, TRUE, (SELECT id FROM country WHERE name = 'Kenya')),
('302932754', 'Sumatra Mandheling', 'Café profond et terreux avec un corps lourd et une faible acidité.', 19.95, TRUE, (SELECT id FROM country WHERE name = 'Indonésie')),
('327302954', 'Costa Rican Tarrazu', 'Café vif et net avec une finition propre et une acidité vive.', 24.50, TRUE, (SELECT id FROM country WHERE name = 'Costa Rica')),
('549549090', 'Vietnamese Robusta', 'Café audacieux et fort avec une saveur robuste distinctive.', 16.75, TRUE, (SELECT id FROM country WHERE name = 'Vietnam')),
('582954954', 'Tanzanian Peaberry', 'Acidité vive avec un profil de saveur rappelant le vin et un corps moyen.', 26.80, TRUE, (SELECT id FROM country WHERE name = 'Tanzanie')),
('589100954', 'Jamaican Blue Mountain', 'Reconnu pour sa saveur douce, son acidité vive et son absence d''amertume.', 39.25, TRUE, (SELECT id FROM country WHERE name = 'Jamaïque')),
('650753915', 'Rwandan Bourbon', 'Café avec des notes florales prononcées, une acidité vive et un corps moyen.', 21.90, TRUE, (SELECT id FROM country WHERE name = 'Rwanda')),
('795501340', 'Panamanian Geisha', 'Café rare aux arômes floraux complexes, une acidité brillante et un profil de saveur distinctif.', 42.00, TRUE, (SELECT id FROM country WHERE name = 'Panama')),
('954589100', 'Peruvian Arabica', 'Café équilibré avec des notes de chocolat, une acidité modérée et un corps velouté.', 19.40, FALSE, (SELECT id FROM country WHERE name = 'Pérou')),
('958090105', 'Hawaiian Kona', 'Café rare au goût riche, une acidité douce et des nuances subtiles.', 55.75, FALSE, (SELECT id FROM country WHERE name = 'Hawaï')),
('691550753', 'Nicaraguan Maragogipe', 'Café avec des notes de fruits, une acidité vive et un corps plein.', 28.60, FALSE, (SELECT id FROM country WHERE name = 'Nicaragua'));


-- Inserer les données de transition dans la table "coffee_characteristic"
INSERT INTO coffee_characteristic (coffee_id, characteristic_id) VALUES
    ((SELECT id FROM coffee WHERE reference = '100955890'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '100955890'), (SELECT id FROM characteristic WHERE name = 'Épicé')),
    ((SELECT id FROM coffee WHERE reference = '100955894'), (SELECT id FROM characteristic WHERE name = 'Acide')),
    ((SELECT id FROM coffee WHERE reference = '105589090'), (SELECT id FROM characteristic WHERE name = 'Doux')),
    ((SELECT id FROM coffee WHERE reference = '105589090'), (SELECT id FROM characteristic WHERE name = 'Fruité')),
    ((SELECT id FROM coffee WHERE reference = '134009550'), (SELECT id FROM characteristic WHERE name = 'Doux')),
    ((SELECT id FROM coffee WHERE reference = '256505890'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '295432730'), (SELECT id FROM characteristic WHERE name = 'Doux')),
    ((SELECT id FROM coffee WHERE reference = '295432730'), (SELECT id FROM characteristic WHERE name = 'Acide')),
    ((SELECT id FROM coffee WHERE reference = '302932754'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '327302954'), (SELECT id FROM characteristic WHERE name = 'Acide')),
    ((SELECT id FROM coffee WHERE reference = '549549090'), (SELECT id FROM characteristic WHERE name = 'Épicé')),
    ((SELECT id FROM coffee WHERE reference = '582954954'), (SELECT id FROM characteristic WHERE name = 'Fruité')),
    ((SELECT id FROM coffee WHERE reference = '582954954'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '589100954'), (SELECT id FROM characteristic WHERE name = 'Doux')),
    ((SELECT id FROM coffee WHERE reference = '650753915'), (SELECT id FROM characteristic WHERE name = 'Fruité')),
    ((SELECT id FROM coffee WHERE reference = '795501340'), (SELECT id FROM characteristic WHERE name = 'Fruité')),
    ((SELECT id FROM coffee WHERE reference = '954589100'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '954589100'), (SELECT id FROM characteristic WHERE name = 'Chocolaté')),
    ((SELECT id FROM coffee WHERE reference = '958090105'), (SELECT id FROM characteristic WHERE name = 'Doux')),
    ((SELECT id FROM coffee WHERE reference = '691550753'), (SELECT id FROM characteristic WHERE name = 'Corsé')),
    ((SELECT id FROM coffee WHERE reference = '691550753'), (SELECT id FROM characteristic WHERE name = 'Fruité'));