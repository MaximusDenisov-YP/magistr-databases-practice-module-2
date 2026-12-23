-- 1. Аэропорты Москвы
SELECT *
FROM bookings.airports_data
WHERE city ->> 'ru' = 'Москва';

-- 2. Модели Airbus по возрастанию дальности полёта
SELECT *
FROM bookings.airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%'
ORDER BY range;

-- 3. Прибывшие рейсы
-- Последние 20 строк по времени прибытия. Связь по route_no задана в уроке.
SELECT r.route_no,
       r.departure_airport,
       r.arrival_airport,
       a.airport_name ->> 'ru' AS departure_airport_name,
       f.actual_arrival
FROM bookings.routes AS r
JOIN bookings.airports_data AS a ON a.airport_code = r.departure_airport
JOIN bookings.flights AS f ON f.route_no = r.route_no
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
