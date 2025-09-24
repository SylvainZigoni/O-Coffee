# O'Coffee

## MLD

Comme nous avons une relation many to many entre characteristic et coffee, il faut ajouter une table intermédiaire

COFFEE (**id**, reference, name, disponibility, price, description, #country_id)  
COUNTRY (**id**, name)  
CHARACTERISTIC (**id**, name)
COFFEE_CHARACTERISTIC (**id**, #coffee_id, #characteristic_id)
