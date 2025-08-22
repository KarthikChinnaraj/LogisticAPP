---create userdata table

create table dbo.UsersData
(
	UserID bigint primary key identity(100,1),
	Firstname varchar(60)Not Null,
	Lastname varchar(60)Not Null,
	Gender varchar(60)Not Null,
	Age int Not Null,
	City varchar(60)Not Null,
	State varchar(60)Not Null,
	Country varchar(60)Not Null,
	CreatedOn datetime default getdate(),
    IsDeleted bit default 0,
    DeletedOn datetime
)


