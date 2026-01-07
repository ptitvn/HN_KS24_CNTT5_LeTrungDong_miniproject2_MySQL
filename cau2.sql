SELECT b.booking_id, g.guest_name, r.room_type, b.check_in
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
JOIN rooms r ON b.room_id = r.room_id;

SELECT g.guest_name, COUNT(b.booking_id) AS so_lan_dat
FROM guests g
LEFT JOIN bookings b ON g.guest_id = b.guest_id
GROUP BY g.guest_name;

SELECT b.booking_id, r.room_id, r.room_type,
       (b.check_out - b.check_in) AS so_ngay_o,
       r.price_per_day,
       (b.check_out - b.check_in) * r.price_per_day AS doanh_thu
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id;

SELECT r.room_id, r.room_type,
       SUM((b.check_out - b.check_in) * r.price_per_day) AS tong_doanh_thu
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_type;

SELECT r.room_type,
       SUM((b.check_out - b.check_in) * r.price_per_day) AS tong_doanh_thu
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_type;

SELECT g.guest_name, COUNT(b.booking_id) AS so_lan_dat
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
GROUP BY g.guest_name
HAVING COUNT(b.booking_id) >= 2;

SELECT r.room_type, COUNT(b.booking_id) AS so_luot_dat
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_type
ORDER BY so_luot_dat DESC
LIMIT 1;
