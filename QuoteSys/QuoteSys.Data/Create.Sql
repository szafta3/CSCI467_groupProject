/*  Fall 2026 CSCI 467 - PRIM Intro to Software Engineering
    Group 5B
        Hyder Ali Mir
        Lakshitha Mulumudi
        Nicholas Clearwater
        Shazia Fatima

    Create.sql: 
        Generate the Associate and Quote Database
        Note: SQLite syntax
*/

-- Begin the database generation from scratch
/*
drop table if exists Associate;
drop table if exists LineItem;
drop table if exists SecretNote;
drop table if exists Customer;
drop table if exists Quote;
*/

-- Associate(AssociateId, Name, Passwd, Address, Commission)
create table if not exists Associate
(
    AssociateId integer not null unique
        constraint Associate_pk
            primary key autoincrement,
    Name        text,
    Passwd      text,
    Address     text,
    Commission  real
);

-- LineItem(LineItemId, Description, Amount)
create table if not exists LineItem
(
    LineItemId integer not null unique
        constraint Associate_pk
            primary key autoincrement,
    Description text,
    Amount real
);

-- SecretNote(SecretNoteId, Description)
create table if not exists SecretNote
(
    SecretNoteId integer not null unique
        constraint Associate_pk
            primary key autoincrement,
    Description text
);

-- From the legacy quote database. It's useful to have our own copy of the
-- database info to manipulate rather than constantly query the other database.
create table if not exists Customer
(
    CustomerId integer not null unique
        constraint Associate_pk
            primary key autoincrement,
    /*foreign key references LegacyDB*/
    Name    text,
    City    text,
    Street  text,
    Contact text
);

-- Quote(QuoteId, AssociateId, CustomerId, LineItemId, SecretNoteId, IsPercent, Discount, Status)
create table if not exists Quote
(
    QuoteId integer not null unique
        constraint Associate_pk
            primary key autoincrement,
    AssociateId  int references Associate(AssociateId),
    CustomerId   int references Customer(CustomerId),
    LineItemId   int references LineItem(LineItemId),
    SecretNoteId int references SecretNote(SecretNoteId),
    IsPercent   blob,
    Discount    real,
    Status      text,
    Date        time
);
