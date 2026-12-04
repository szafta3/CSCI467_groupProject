
INSERT INTO Associate (Name, Passwd, Address, Commission) VALUES ('Sarah', 'Sara', 'Sarathan', 50);
INSERT INTO LineItem (Description, Amount) VALUES ( 'Reportedly, this is a line item', 17000);
INSERT INTO SecretNote (Description) VALUES ('This is a secret note');
INSERT INTO Customer (Name, City, Street, Contact) VALUES ( 'Is', 'This', 'A', 'Customer');

INSERT INTO Quote (QuoteId, AssociateId, CustomerId, LineItemId, SecretNoteId, IsPercent, Discount, Status, Date) VALUES (1, 5, 1, 1, 23, 0, 50, 'Finalized', null);
