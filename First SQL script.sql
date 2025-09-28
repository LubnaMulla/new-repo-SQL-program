Create DATABASE startersql;
USE startersql;
CREATE TABLE users (
 
 id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    
    SELECT * FROM users;
    
    INSERT INTO users  VALUES
   (1, 'Lubna','lubna@gmail.com','female','2025-06-20',default),
    (2, 'Amyra','Amyra@gmail.com','female','2025-06-18',default),
    (3, 'Kitty','Kitty@gmail.com','Other','2025-06-27',default);
   
   