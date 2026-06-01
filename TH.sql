

CREATE TABLE OldCustomers (
                              id SERIAL PRIMARY KEY,
                              name VARCHAR(100),
                              city VARCHAR(50)
);

CREATE TABLE NewCustomers (
                              id SERIAL PRIMARY KEY,
                              name VARCHAR(100),
                              city VARCHAR(50)
);

SELECT name, city
FROM OldCustomers

UNION

SELECT name, city
FROM NewCustomers;

SELECT name, city
FROM OldCustomers

INTERSECT

SELECT name, city
FROM NewCustomers;

SELECT
    city,
    COUNT(*) AS customer_count
FROM (
         SELECT name, city FROM OldCustomers
         UNION ALL
         SELECT name, city FROM NewCustomers
     ) t
GROUP BY city;

SELECT
    city,
    COUNT(*) AS customer_count
FROM (
         SELECT name, city FROM OldCustomers
         UNION ALL
         SELECT name, city FROM NewCustomers
     ) t
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count)
    FROM (
             SELECT
                 COUNT(*) AS city_count
             FROM (
                      SELECT name, city FROM OldCustomers
                      UNION ALL
                      SELECT name, city FROM NewCustomers
                  ) x
             GROUP BY city
         ) y
);