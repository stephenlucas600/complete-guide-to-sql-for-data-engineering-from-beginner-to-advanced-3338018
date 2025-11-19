CREATE ROLE ClaimAnalyst loGIN PASSWORD 'securepassword';

CREATE ROLE claimManager LOGIN PASSWORD 'anothersecurepassword';

GRANT select on Claim, Policies, PolicyTypes, to ClaimAnalyst;
GRANT select, insert, update, delete on Claim, Policies, PolicyTypes to claimManager;

CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender CHAR(1),
    Address VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    ZipCode VARCHAR(10)
);

CREATE TABLE PolicyTypes (
    PolicyTypeID SERIAL PRIMARY KEY,
    PolicyTypeName VARCHAR(50),
    Description TEXT
);

CREATE TABLE Policies (
    PolicyID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    PolicyTypeID INT REFERENCES PolicyTypes(PolicyTypeID),
    PolicyStartDate DATE,
    PolicyEndDate DATE,
    Premium DECIMAL(10,2)
);

CREATE TABLE Claims (
    ClaimID SERIAL PRIMARY KEY,
    PolicyID INT REFERENCES Policies(PolicyID),
    ClaimDate DATE,
    ClaimAmount DECIMAL(10,2),
    ClaimDescription TEXT,
    ClaimStatus VARCHAR(50)
);

INSERT INTO PolicyTypes (PolicyTypeName, Description) VALUES
('Auto', 'Covers damages related to vehicles'),
('Home', 'Covers damages to home and property'),
('Health', 'Covers medical expenses'),
('Life', 'Provides financial support to beneficiaries');

INSERT INTO Customers (FirstName, LastName, DateOfBirth, Gender, Address, City, State, ZipCode) VALUES
('John', 'Doe', '1980-05-15', 'M', '123 Elm St', 'Springfield', 'IL', '62701'),
('Jane', 'Smith', '1990-08-22', 'F', '456 Oak St', 'Springfield', 'IL', '62702'),
('Alice', 'Johnson', '1975-12-30', 'F', '789 Pine St', 'Springfield', 'IL', '62703');

INSERT INTO Policies (CustomerID, PolicyTypeID, PolicyStartDate, PolicyEndDate, Premium) VALUES
(1, 1, '2023-01-01', '2024-01-01', 1200.00),
(2, 2, '2023-02-15', '2024-02-15', 1500.00),
(3, 3, '2023-03-10', '2024-03-10', 800.00);

INSERT INTO Claims (PolicyID, ClaimDate, ClaimAmount, ClaimDescription, ClaimStatus) VALUES
(1, '2023-06-01', 5000.00, 'Car accident on highway', 'Pending'),
(2, '2023-07-15', 20000.00, 'House fire damage', 'Approved'),
(3, '2023-08-20', 1500.00, 'Medical surgery claim', 'Denied');

SELECT
pt.PolicyTypeName,
COUNT(c.ClaimID) AS TotalClaims,
from claims c
JOIN Policies p ON c.PolicyID = p.PolicyID
JOIN PolicyTypes pt ON p.PolicyTypeID = pt.PolicyTypeID
GROUP BY pt.PolicyTypeName
ORDER BY TotalClaims DESC;

SELECT
  DATE_TRUNC('month', ClaimDate) AS ClaimMonth,
  COUNT(*) AS TotalClaims,
  AVG(ClaimAmount) AS AverageClaimAmount
FROM
  Claims
GROUP BY
  ClaimMonth
ORDER BY
  ClaimMonth;

CREATE INDEX idx_claim_claimdate ON Claims(ClaimDate);