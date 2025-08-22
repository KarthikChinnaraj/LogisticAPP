/*
---Created By Karthik C
---Created On 17-01-2023
---Reason  Perform CRUD operation on Logistics table 
*/
alter procedure dbo.USP_LogisticsApplication
(
	@Option varchar(10),
	@Firstname varchar(60)='',
	@Lastname varchar(60)='',
	@Gender varchar(60)='',
	@Age int=0,
	@ID int=0,
	@City varchar(60)='',
	@State varchar(60)='',
	@Country varchar(60)='',
	@Username varchar(60)='',
	@Password varchar(60)='',
	@Designation varchar(60)='',
	@Employeename varchar(60)='',
	@Address varchar(60)='',
	@Email varchar(60)='',
	@Productname varchar(60)='',
	@Company varchar(60)='',
	@EnterBy varchar(60)='',
	@Price bigint=0,
	@FromAddress varchar(60)='',
	@Color varchar(60)='',
	@Type varchar(60)='',
	@Description varchar(60)='',
	@DeletedOn datetime='',
	@IsDeleted bit=0
)
As
Begin
	if @Option='Select'
	Begin
		select Username,Password
		from dbo.LoginData with(nolock) 
		where Username=@Username and Password=@Password
	End
	else if @Option='selectuser'
	Begin
		select UserId 
		from dbo.UserType with(nolock)
		where designation=(Select Usertype
		from dbo.LoginData with(nolock)
		where Username=@Username)
	End
	else if @Option='singleprod'
	Begin
		select ProductID,Productname,Type,FromAddress,Color,Description,Price,Company 
		from dbo.LogisticsProduct with(nolock)
		where ProductID=@Id
	End
	else if @Option='produpdate'
	Begin
	    update dbo.LogisticsProduct
	    set Productname=@Productname,FromAddress=@FromAddress,Color=@Color,Description=@Description,Company=@Company,Type=@Type,Price=@Price
        where ProductID=@Id
	End
	else if @option='prodinsert'
	Begin
		insert into dbo.LogisticsProduct(Productname,FromAddress,Color,Description,Company,Price,Type,EnterBy,DeletedOn)
		values(@Productname,@FromAddress,@Color,@Description,@Company,@Price,@Type,@EnterBy,@DeletedOn)
	End
	else if @Option='ProdSelect'
	Begin
		select ProductID,Productname,Description,FromAddress,Color,Company,Price,EnterBy,Type
		from dbo.LogisticsProduct with(nolock)
		where IsDeleted=0
	End
	else if @Option='ActProduct'
	Begin
		select ProductID,Productname,Description,FromAddress,Color,Company,Price,Type
		from dbo.LogisticsProduct with(nolock)
		where IsDeleted=0 and Active=1
	End
	else if @Option='singleprod'
	Begin
		select ProductID,Productname,Description,FromAddress,Color,Company,Price,Type 
		from dbo.LogisticsProduct with(nolock)
		where ProductId=@Id
	End
	else if @Option='activate'
	Begin
		update dbo.LogisticsProduct
		set Active=1
		where ProductID=@Id
	End
	else if @Option='delete'
	Begin
		update dbo.LogisticsProduct
		set IsDeleted=1,DeletedOn=Getdate()
		where ProductID=@Id
	End
	else
	Begin
		select 'Invalid Option'
	End
End

