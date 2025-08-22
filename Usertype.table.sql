---Create UserType table

create table dbo.Usertypes
(
	ID bigint primary key identity(1,1),
	Usertype varchar(60)Not Null,
	CreatedOn datetime default getdate(),
    IsDeleted bit default 0,
    DeletedOn datetime
)