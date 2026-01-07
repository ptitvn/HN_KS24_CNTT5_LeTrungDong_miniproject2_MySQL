SELECT room_id, room_type, price_per_day
FROM rooms
WHERE price_per_day > (SELECT AVG(price_per_day) FROM rooms);

SELECT g.guest_name, g.phone
FROM guests g
LEFT JOIN bookings b ON g.guest_id = b.guest_id
WHERE b.booking_id IS NULL;

SELECT r.room_id, r.room_type, COUNT(b.booking_id) AS so_luot_dat
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_type
ORDER BY so_luot_dat DESC
LIMIT 1;
