---Create Login table

create table dbo.LoginData
(
	LoginID bigint primary key identity(1,1),
	UserID bigint Not Null,
	Username varchar(60)Not Null,
	Password varchar(60)Not Null,
	Usertype varchar(60)Not Null,
	CreatedOn datetime default getdate(),
    IsDeleted bit default 0,
    DeletedOn datetime
)