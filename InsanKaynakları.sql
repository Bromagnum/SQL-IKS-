create database InsanKaynaklarý
go
use InsanKaynaklarý
go

create table Personel(
PersonelId int not null primary key identity (1,1),
Ad nvarchar(20) not null,
Tc varchar(11) not null,
SoyAd nvarchar(20) not null,
TelefonNo varchar(10) not null,
DogumTarih Date not null,
Cinsiyet char(1) not null,--E , K
MedeniHal char(1) not null,--E ,B
KanGrubu nvarchar(10) not null,
EgitimDurumu nvarchar(100) not null,
Askerlik nvarchar(10) not null,
SGKNo varchar(20) not null,
Maas decimal(10,2) not null,
)
go
create table Teskilat(
TeskilatId int not null primary key identity (1,1),
TeskilatAdý nvarchar(50) not null,
UstTeskilatId int not null foreign key references Teskilat(TeskilatId),
TeskilatTur nvarchar(50) not null 
)
go

create table Malzeme(
MalzemeId int not null primary key identity(1,1),
TeskilatId int not null foreign key references Teskilat(TeskilatId),
MalzemeAdý nvarchar(50) not null,
Miktar int not null,
Birim nvarchar(10),
)
go
create table Kadro(
KadroId int not null primary key identity(1,1),
TeskilatId int not null foreign key references Teskilat(TeskilatId),
PozisyonAd nvarchar(20) not null,
PersonelSayýsý varchar(50) not null,
)
go
create table GörevDagýlým(
GorevId int not null primary key identity(1,1),
PersonelId int not null foreign key references Personel(PersonelId),
TeskilatId int not null foreign key references Teskilat(TeskilatId),
PozisyonAd nvarchar(20) not null,
BaslamaTarih date not null,
BitisTarih date,
)
go
create table Mesai(
MesaiId int not null primary key identity(1,1),
PersonelId int not null foreign key references Personel(PersonelId),
Tarih date not null,
GirisSaat time not null,
CýkýsSaat time not null,
)
go
create table Izýn(
IzýnId int not null primary key identity(1,1),
PersonelId int not null foreign key references Personel(PersonelId),
Baslangýctarih date not null,
Bitistarih date not null,
IzýnTuru nvarchar(20) not null,
OnayDurum bit not null
)
go
create table Bordro(
BordroId int not null primary  key identity(1,1),
PersonelId int not null foreign key references Personel(PersonelId),
Ay int not null,
Yýl int not null,
MaasTutar decimal(10,2) not null,
Kesinti decimal(10,2) not null,
EkOdeme decimal(10,2) not null,
NetOdeme decimal(10,2) not null
)
go
create table KariyerPlanlama(
KariyerId int not null primary key identity(1,1),
MevcutPozisyon nvarchar(20) not null,
HedefPozisyon nvarchar(20) not null,
GerekenEgitim nvarchar(100) not null,
GerekenSure int 
)
go
