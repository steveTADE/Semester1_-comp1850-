--How many restaurants does Leeds Eats have?
SELECT COUNT(*) AS num_restaurants FROM restaurants;
--2. What is the most expensive menu item's price? And the cheapest?
SELECT MIN(price) FROM menu_item;
SELECT MAX(price) FROM menu_item;
--3. What is the average rating of an order? Round it to 2 decimal places and name the column sensibly.
SELECT ROUND(AVG(rating), 1)) as avg_rating FROM reviews;
--4. How many menu items are vegetarian?
SELECT COUNT(*) AS veg_items FROM menu_item WHERE is_vegetarian = 1;
--5. What is the total of all delivery fees Leeds Eats has charged?
SELECT ROUND(SUM()) AS  FROM ;