# O'Coffee

## MPD

### Table COFFEE

| Champ              | Type        | Clé primaire | Contraintes     | notes                                     |
| ------------------ | ----------- | ------------ | --------------- | ----------------------------------------- |
| id                 | INT         | [x]          | UNIQUE          | Identifiant unique pour un café           |
| reference          | VARCHAR(15) |              | UNIQUE NOT NULL | Référence du café                         |
| name               | VARCHAR(50) |              | UNIQUE NOT NULL | Nom du café                               |
| disponibility      | BOOLEAN     |              | NOT NULL        | Indique si le café est disponible oui/non |
| price              | DECIMAL     |              | NOT NULL        | Prix au kg du café                        |
| description        | TEXT        |              | NULLABLE        | Description du café                       |
| #country_id        | INT         |              | NOT NULL        | Clé etrangère du pays d'origine           |
| #characteristic_id | INT         |              | NOT NULL        | Clé etrangère du la catégorie du produit  |

### Table COUNTRY

| Champ | Type        | Clé primaire | Contraintes            | notes                         |
| ----- | ----------- | ------------ | ---------------------- | ----------------------------- |
| id    | INT         | [x]          | AUTO_INCREMENT, UNIQUE | Référence unique pour le pays |
| name  | VARCHAR(50) |              | NOT NULL, UNIQUE       | Nom du pays                   |

### Table CHARACTERISTIC

| Champ | Type        | Clé primaire | Contraintes            | notes                                               |
| ----- | ----------- | ------------ | ---------------------- | --------------------------------------------------- |
| id    | INT         | [x]          | AUTO_INCREMENT, UNIQUE | Référence unique pour la caractéristique du produit |
| name  | VARCHAR(50) |              | NOT NULL, UNIQUE       | Nom de la caractéristique                           |

### Table COFFEE_CHARACTERISTIC

| Champ              | Type | Clé primaire | Contraintes            | notes                                                      |
| ------------------ | ---- | ------------ | ---------------------- | ---------------------------------------------------------- |
| id                 | INT  | [x]          | AUTO_INCREMENT, UNIQUE | Référence unique pour la combinaison café-charactéristique |
| #coffee_id         | INT  |              | NOT NULL               | Identifiant café pour la liaison                           |
| #characteristic_id | INT  |              | NOT NULL               | Identifiant charac pour la laison                          |
