USE sakila;

SELECT customer_id, first_name, last_name, 
	customer.address_id AS customer_address_id,
	address.address_id AS address_address_id,
	address,
	postal_code,
	city_id
FROM 
	customer
	INNER JOIN address ON customer.address_ID = address.address_id;


SELECT Rental_Id, Rental_Date, Rental.Customer_Id, Customer.Customer_Id
	FROM Rental
	INNER JOIN customer
ON Rental.Customer_Id = Customer.Customer_Id;

SELECT Film_Actor.Actor_Id, Film_Actor.Film_Id, Actor.First_Name, Actor.Last_Name, Film.Title, Film.Release_Year
FROM Film_Actor
INNER JOIN Film
ON Film_Actor.Film_Id = Film.Film_ID
INNER JOIN Actor
ON Film_Actor.Film_Id = Film.Film_Id;