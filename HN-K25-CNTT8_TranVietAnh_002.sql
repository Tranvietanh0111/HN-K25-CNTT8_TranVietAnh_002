create database library_manage;
use library_manage;


create table members(
	member_id char (5) primary key,
    member_name varchar(50) not null ,
    member_dob date ,
    member_phone varchar (15),
    member_type enum ('sinh viên','giảng viên','độc giả'),
    member_address varchar(255)
);
create table books(
	book_id char (4) primary key,
    book_title text,
    author varchar(100),
    category varchar (100),
    book_value decimal(10,2) check (book_value>0),
    book_status bit default 1
);
create table borrowRecords(
	borrow_id char (5) primary key,
    member_id char (5),
    book_id char (4) ,
    quantity int not null check (quantity>0),
    borrow_date date default (current_date()),
    due_date date ,
    extend int not null check(extend>=0 and extend<=1),
    borrow_status enum('borrowing','returned','overdue'),
    check(due_date>borrow_date),
    foreign key (member_id) references members(member_id),
    foreign key (book_id) references books(book_id)

);
create table fines(
	fine_id char (5) primary key,
    borrow_id char (5) ,
    fine_reason enum ('trả trễ','làm hỏng','làm mất'),
    fine_amount decimal(10,2) default 0,
    fine_status enum('chưa thanh toán','đã thanh toán'),
    fine_date date  default (current_date()),
    foreign key(borrow_id) references borrowrecords (borrow_id)

);


insert into members
values ('TH001','Nguyễn Văn Hùng','1998-03-15','09012345678','sinh viên','Hà Nội'),
		('TH002','Trần Thị Lan','2000-07-22','0912345678','sinh viên','Đà Nẵng'),
        ('TH003','LÊ Minh Tuấn','1985-11-30','0933456789','giảng viên','TP.HCM'),
        ('TH004','Phạm Thu Hương','1995-05-10','0944567890','độc giả','Hải PHòng'),
        ('TH005','Đỗ Quang Minh','2002-09-18','0955678901','sinh viên','Cần Thơ')

;
insert into books
values('S001','Lập trình python cơ bản','Nguyễn Thành Nam','Công nghệ',120000,1),
		('S002','Giải tích toán học','Trần Văn Minh','Toán học',95000,1),
        ('S003','văn học Việt NAm hiện đại','Lê Thu Hà','Văn học',75000,0),
        ('S004','Cơ sở dữ liệu nâng cao','Phạm Duy Khánh','Công nghệ',140000,1),
        ('S005','Tâm lý học đại cương','Hoàng Mai Anh','Tâm lý',85000,1);


insert into borrowRecords
values ('PM001','TH001','S001',1,'2026-05-01','2026-05-15',0,'returned'),
		('PM002','TH002','S004',1,'2026-05-03','2026-05-17',0,'borrowing'),
        ('PM003','TH001','S002',2,'2026-05-05','2026-05-19',1,'borrowing'),
        ('PM004','TH003','S001',1,'2026-05-07','2026-05-21',0,'returned'),
        ('PM005','TH004','S003',1,'2026-05-10','2026-05-24',0,'overdue'),
        ('PM006','TH005','S002',1,'2026-05-08','2026-05-22',0,'overdue');


insert into  fines
values('PT001','PM005','Trả trễ',50000,'Chưa thanh toán','2026-05-25'),
		('PT002','PM003','Trả trễ',30000,'Chưa thanh toán','2026-05-20');
        

-- PHẦN II
-- 2.1
update fines
set fine_amount=fine_amount-5000
where fine_status='Chưa thanh toán'
and fine_amount >30000;

-- 2.
/*
không xóa được vì thành viên lê minh tuấn đang có id tham chiếu đến bảng borowrecords
muôn xóa thì phải xóa dữ liệu liên quan đến le minh tuấn bên bảng borowrecords trước
*/

delete from  borrowrecords 
where member_id='TH003';

delete from  members 
where member_id='TH003';

-- PHẦN III
-- 3.1
select borrow_id ,member_id,book_id,borrow_date,due_date
from borrowrecords
where due_date between '2026-05-17' and '2026-05-21';

-- 3.2
select  member_id,member_name,member_phone,member_address
from members
where member_name like '%Hương' and member_address='Hải phòng';

-- 3.3
select * 
from borrowrecords
order by borrow_date DESC limit 3;

-- PHẦN IV

-- 4.1
select member_name, fine_amount
from members m join borrowrecords b on m.member_id=b.member_id
			join fines f on b.borrow_id=f.borrow_id;

-- 4.2

select m.member_id, member_name , count(member_name) as 'số lần mượn'
from members m left join borrowrecords b on m.member_id=b.member_id
group by member_id
having count(member_name)>=2;
            
-- 4.3
select b.borrow_id,member_id,due_date
from borrowrecords b left join fines f on b.borrow_id=f.borrow_id
where borrow_status = 'overdue' and b.borrow_id not in(select borrow_id
from fines);


-- PHAN V
-- 5.1
select b.book_id,book_title,author,book_value
from  books b left join borrowrecords br on b.book_id=br.book_id
where b.book_id not in (select book_id
from borrowrecords)







