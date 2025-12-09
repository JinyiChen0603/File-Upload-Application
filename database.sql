CREATE TABLE IF NOT EXISTS User (
    id_key TEXT PRIMARY KEY,      -- Unique username, acts as the primary key
    full_name TEXT NOT NULL,       -- Full name of the user
    phone_number TEXT NOT NULL,    -- Phone number of the user
    email TEXT NOT NULL,           -- Email of the user
    password TEXT NOT NULL         -- Password of the user
);

INSERT INTO User (id_key, full_name, phone_number, email, password) 
VALUES ('jane_doe', 'Jane Doe', '0987654321', 'jane.doe@example.com', 'securepassword');



CREATE TABLE IF NOT EXISTS Scroll (
    scroll_id INTEGER PRIMARY KEY AUTOINCREMENT,  -- Automatically incrementing scroll ID
    uploader_id TEXT NOT NULL,                    -- Username of the uploader
    title TEXT NOT NULL,                          -- Title or name of the scroll
    upload_date TEXT NOT NULL,                    -- Upload date 
    FOREIGN KEY (uploader_id) REFERENCES User(id_key) -- Foreign key reference to the User table
);


INSERT INTO Scroll (uploader_id, title, upload_date) 
VALUES ('jane_doe', 'Testing scroll', '2024-09-12');