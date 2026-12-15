-- 1. Аэропорты Москвы
SELECT *
FROM bookings.airports_data
WHERE city ->> 'ru' = 'Москва'
ORDER BY airport_code;

-- 2. Модели Airbus по возрастанию дальности полёта
SELECT *
FROM bookings.airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range, airplane_code;

-- 3. Последние 20 строк по времени прибытия
SET TIME ZONE 'UTC';

SELECT r.route_no,
       r.departure_airport,
       r.arrival_airport,
       a.airport_name ->> 'ru' AS departure_airport_name,
       f.actual_arrival
FROM bookings.flights AS f
JOIN bookings.routes AS r ON r.route_no = f.route_no
JOIN bookings.airports_data AS a ON a.airport_code = r.departure_airport
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
