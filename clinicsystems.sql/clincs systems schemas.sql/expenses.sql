CREATE TABLE expenses (
    eid VARCHAR(30) PRIMARY KEY,
    cid VARCHAR(20),
    description VARCHAR(100),
    amount INT,
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);