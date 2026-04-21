-- LEFT JOIN
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

-- logic
-- LEFT JOIN lấy tất cả Rooms, nếu không có booking thì b.room_id = NULL
-- Lọc IS NULL thì chính là các phòng chưa từng được đặt

-- Cách khác:
SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id 
    FROM Bookings 
    WHERE room_id IS NOT NULL
);

-- Giải thích:
-- Loại bỏ NULL trong subquery để tránh lỗi logic