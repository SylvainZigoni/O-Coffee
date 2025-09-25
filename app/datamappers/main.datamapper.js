import client from "../db/client.js";

const mainMapper = {
	async countCoffee() {
		const results = await client.query({
			text: `
                SELECT
                    count (*) AS coffee_number
                FROM
                    coffee
                ;`,
		});
		return results.rows[0];
	},

	async getLastCoffees(pNumber) {
		const results = await client.query({
			text: `
                SELECT
                    coffee.*,
                    country.name AS country_name,
                    JSON_AGG (
                        JSON_BUILD_OBJECT(
                            'characteristic', characteristic.name
                        )
                    )
                FROM
                    coffee
                JOIN
                    country ON coffee.country_id = country.id
                JOIN
                    coffee_characteristic ON coffee_characteristic.coffee_id = coffee.id
                JOIN
                    characteristic ON coffee_characteristic.characteristic_id = characteristic.id
                GROUP BY
                    coffee.id, country.name
                ORDER BY
                    coffee.id DESC
                LIMIT $1
                ;`,
			values: [pNumber],
		});
		return results.rows;
	},

	async getCoffeeById(pId) {
		const results = await client.query({
			text: `
                SELECT
                    coffee.*,
                    country.name AS country_name,
                    JSON_AGG (
                        JSON_BUILD_OBJECT(
                            'characteristic', characteristic.name
                        )
                    ) AS characteristics
                FROM
                    coffee
                JOIN
                    country ON coffee.country_id = country.id
                JOIN
                    coffee_characteristic ON coffee_characteristic.coffee_id = coffee.id
                JOIN
                    characteristic ON coffee_characteristic.characteristic_id = characteristic.id
                WHERE
                    coffee.id = $1
                GROUP BY
                    coffee.id, country.name
                ORDER BY
                    coffee.id DESC
                ;`,
			values: [pId],
		});
		return results.rows[0];
	},
};

export default mainMapper;
