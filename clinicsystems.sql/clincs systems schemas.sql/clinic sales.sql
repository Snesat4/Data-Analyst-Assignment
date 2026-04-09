CREATE TABLE clinic_sales (
    oid VARCHAR(30) PRIMARY KEY,
    uid VARCHAR(20),
    cid VARCHAR(20),
    amount INT,
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);