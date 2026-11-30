--How many restaurants are there of each cuisine?
SELECT cuisine, COUNT(restaurant_id) AS type_of_cuisine FROM restaurants GROUP BY cuisine;
--2. How many menu items does each restaurant offer? Show restaurant_id and the count.
--SELECT answer FROM lectuerer;
--3. What is the average menu item price at each restaurant?
--SELECT answer FROM lectuerer;
--4. Which restaurant offers the most menu items?
--SELECT answer FROM lectuerer;
--5. How many orders are there of each status?
--SELECT answer FROM lectuerer;