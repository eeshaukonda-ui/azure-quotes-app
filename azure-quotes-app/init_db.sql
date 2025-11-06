CREATE TABLE Quotes (
    id INT IDENTITY(1,1) PRIMARY KEY,
    quote NVARCHAR(500)
);

INSERT INTO Quotes (quote) VALUES
('The best way to predict the future is to invent it.'),
('Life is what happens when you’re busy making other plans.'),
('Do not go where the path may lead, go instead where there is no path and leave a trail.'),
('In the middle of difficulty lies opportunity.'),
('The journey of a thousand miles begins with one step.');
