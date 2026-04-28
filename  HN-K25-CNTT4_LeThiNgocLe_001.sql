create database plays;
use plays;

create table Games (
	game_id varchar(5) primary key, -- Mã trò chơi
    game_name varchar(100) not null, -- Tên game
    genre varchar(50) not null, -- Thể loại(MOBA, FPs,...)
    developer varchar(100) not null -- Nhà phát triển 
);

create table Matches (
	match_id varchar(5) primary key, -- Mã trận đấu
    game_id varchar(5) not null, -- FK(refs Game)
    arena_name varchar(50) not null, -- Tên nhà thi đấu/Server
    start_time datetime not null, -- Giờ bắt đầu
    entry_fee decimal(10, 2) not null, -- Lệ phí xem/ tham gia
    foreign key(game_id) references Games(game_id)
);

create table Players (
	player_id varchar(5) primary key, -- Mã người chơi
    nickname varchar(100)  not null, -- tên hiển thị trong game
    email varchar(100) not null unique, -- UNIQUE
    rank_level varchar(50) not null -- Thứ hạng(Bạc, Vàng, Cao thủ)
);

create table Registrations (
	reg_id int primary key, -- Auto Increment
    match_id varchar(5) not null, -- FK (refs Matches)
    player_id varchar(5) not null, -- FK (refs Players)
    team_name varchar(50) not null, -- Tên đội (VD: Team A, Team B)
    statuss varchar(20) not null, -- 'Confirmed', 'Pending', 'Canceled'
    foreign key(match_id) references Matches(match_id),
    foreign key(player_id) references Players(player_id)
);

insert into Games (game_id, game_name, genre, developer)
values ('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA 2', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');

insert into Matches (match_id, game_id, arena_name, start_time, entry_fee)
values ('S01', 'G01', 'Stadium A', '2025-11-20 18:00:00', '500000.00'),
('S02', 'G02', 'Studio B', '2025-11-20 20:00:00', '300000.00'),
('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', '200000.00'),
('S04', 'G04', 'Online Server', '2025-11-12 14:00:00', '150000.00');

insert into Players (player_id, nickname, email, rank_level)
values ('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'Tenz', 'tenz@sentinels.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');

insert into Registrations (reg_id, match_id, player_id, team_name, statuss)
values (1, 'S01', 'P01', 'T1', 'Confirmed'),
(2, 'S02', 'P02', 'Sentinels', 'Confirmed'),
(3, 'S01', 'P03', 'NAVI', 'Canceled'),
(4, 'S04', 'P01', 'T1', 'Confirmed'),
(5, 'S03', 'P02', 'MixTeam', 'Pending');

-- 3. Tăng lệ phí 15%
update Matches
set entry_fee = entry_fee * 1.15
where match_id = 'S01';

-- 4. Cập nhật rank_level
update Players
set rank_level = 'Legendary'
where player_id = 'P01';

-- 5. Xoá đơn hàng
delete from Registrations
where statuss = 'Canceled';

-- 6. Thêm ràng buộc
alter table Matches
add constraint chk_entry_fee
check (entry_fee >= 0);

-- 7. Thiết lập giá trị
alter table Registrations
modify statuss varchar(20) not null default 'Pending';

-- 8. Thêm cột
alter table Players
add nationality varchar(50);

-- 9. Liệt kê
select *
from Games
where genre = 'MOBA';

-- 10. Lấy thông tin
select nickname, email
from Players
where nickname like '%e%';

-- 11. Hiển thị danh sách
select match_id, arena_name, start_time
from Matches
order by start_time desc;

-- 12. Lấy ra 3 trận đấu
select *
from Matches
order by entry_fee asc
limit 3;

-- 13. Hiện thị game
select game_name, genre
from Games
limit 2 offset 1;

-- 14. Giảm 20% lệ phí 
update Matches
set entry_fee = entry_fee * 0.8
where match_id = 'S04';

-- 15. Chuyển đổi nicknam
update Players
set nickname = UPPER(nickname);

-- 16. Xoá các trận có phí
delete from Registrations
where match_id in (
    select match_id
    from Matches
   where entry_fee = 0
);

-- 17. Hiển thị đơn đơn kí có trạng thái
select r.reg_id, p.nickname, g.game_name, r.team_name
from Registrations r
join Players p on r.player_id = p.player_id
join Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where r.statuss = 'Confirmed';

-- 18. Liệt kê các trò vs thời gian 
select g.game_name, m.start_time
from Games g
left join Matches m on g.game_id = m.game_id;

-- 19. Tính tổng số đơn đăng kí 
select statuss, COUNT(*) as total_registrations
from Registrations
group by statuss;

-- 21. Lấy thông tin thấp hơn TB
select *
from Matches
where entry_fee < (
    select avg(entry_fee)
    from Matches
);




















