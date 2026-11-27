/*  Fall 2026 CSCI 467 - PRIM Intro to Software Engineering
    Group 5B
        Hyder Ali Mir
        Lakshitha Mulumudi
        Nicholas Clearwater
        Shazia Fatima

    AaQDatabase.sql: 
        Generate the Associate and Quote Database
*/


-- Begin the database generation from scratch
/* 
*/
DROP TABLE IF IT EXISTS Quote;
DROP TABLE IF IT EXISTS Associate;
DROP TABLE IF IT EXISTS Customer;
DROP TABLE IF IT EXISTS LineItem;
DROP TABLE IF IT EXISTS SecretNote;

-- Quote(QuoteId, AssociateId, CustomerId, LineItemId, SecretNoteId, IsPercent, Discount, Status)
CREATE TABLE IF NOT EXISTS Quote (
    QuoteId INT UNIQUE NOT NULL AUTO_INCREMENT,
    AssociateId INT,
    CustomerId INT,
    LineItemId INT,
    SecretNoteId INT,
    IsPercent CHAR(1),
    Discount DOUBLE,
    Status VARCHAR(50)

    PRIMARY KEY(QuoteId),
    FOREIGN KEY(AssociateId) REFERENCES Associate(AssociateId),
    FOREIGN KEY(CustomerId) REFERENCES customers(id),
    FOREIGN KEY(LineItemId) REFERENCES LineItem(LineItemId),
    FOREIGN KEY(SecretNoteId) REFERENCES SecretNote(SecretNoteId)
);

-- Associate(AssociateId, Name, Passwd, Addr, Commission)
CREATE TABLE IF NOT EXISTS Associate (
    AssociateId INT UNIQUE NOT NULL AUTO_INCREMENT,
    Name VARCHAR(50),
    Passwd VARCHAR(20),
    Address VARCHAR(50),
    Commission DOUBLE

    PRIMARY KEY(AssociateId)
);

-- From the legacy quote database. It's useful to have our own copy of the
-- database info to manipulate rather than constantly query the other database.
CREATE TABLE IF NOT EXISTS Customer (
    CustomerId INT UNIQUE NOT NULL AUTO_INCREMENT,
    Name VARCHAR(50),
    City VARCHAR(50),
    Street VARCHAR(50),
    Contact VARCHAR(50),
    
    PRIMARY KEY(CustomerId),
    FOREIGN KEY(CustomerId) REFERENCES customer(id)
);

-- LineItem(LineItemId, Description, Amount)
CREATE TABLE IF NOT EXISTS LineItem (
    LineItemId INT UNIQUE NOT NULL AUTO_INCREMENT,
    Description VARCHAR(50),
    Amount DOUBLE

    PRIMARY KEY(LineItemId)
);

-- SecretNote(SecretNoteId, Description)
CREATE TABLE IF NOT EXISTS SecretNote (
    SecretNoteId INT UNIQUE NOT NULL AUTO_INCREMENT,
    Description VARCHAR(50),

    PRIMARY KEY(SecretNoteId)
);


