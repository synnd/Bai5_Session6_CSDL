-- bẫy NOT IN + NULL 
-- ví dụ room_id NOT IN (SELECT room_id FROM Bookings)
-- tập con (1, 2 null), với room_id = 5 kết quả so sánh :
-- 5 != 1 : true
-- 5!= 2 : true
-- 5 != null : UNKNOWN 
-- => where sẽ hiẻue UNKNOWN là false và không trả vè dòng nào 

-- cách xử lí: sử dùng : left  join 
-- nôi Rooms với Bookings theo room_id => những phòng  không có bản ghi thì cột Bookings sẽ nhận null
select r.room_id,
	r.room_name
from Rooms r
left join Bookings b
on r.room_id = b.room_id
where b.room_id is null;