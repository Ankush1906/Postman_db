CREATE DATABASE  postman_clone_db ;

USE postman_clone_db ;

CREATE TABLE Users (
user_id INT AUTO_INCREMENT PRIMARY KEY ,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
password VARCHAR(200) NOT NULL 
);

CREATE TABLE workspaces (
    workspace_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

-- linking table
CREATE TABLE workspace_users (
    workspace_id INT NOT NULL,
    user_id INT NOT NULL,
    role ENUM('admin','editor','viewer') DEFAULT 'viewer',
    PRIMARY KEY (workspace_id, user_id),
    FOREIGN KEY (workspace_id) REFERENCES workspaces(workspace_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE Collections(
   collection_id INT AUTO_INCREMENT PRIMARY KEY,
   workspace_id INT NOT NULL,
   name VARCHAR(100) NOT NULL,
   created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
   FOREIGN KEY (workspace_id) REFERENCES workspaces(workspace_id)
);

CREATE TABLE requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    collection_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    method ENUM('GET','POST','PUT','DELETE','PATCH','OPTIONS') NOT NULL,
    url TEXT NOT NULL,
    body TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (collection_id) REFERENCES collections(collection_id) ON DELETE CASCADE
);

-- HEADER
CREATE TABLE request_headers(
header_id INT AUTO_INCREMENT PRIMARY KEY,
request_id INT NOT NULL,
key_name VARCHAR(100) NOT NULL,
value TEXT NOT NULL,
FOREIGN KEY (request_id) REFERENCES requests(request_id) ON DELETE CASCADE
);

-- PARAMETER

CREATE TABLE request_parameters (
    param_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    key_name VARCHAR(100) NOT NULL,
    value TEXT,
    FOREIGN KEY (request_id) REFERENCES requests(request_id) ON DELETE CASCADE
);

-- ENVIROMENT TABLE

CREATE TABLE environments (
    env_id INT AUTO_INCREMENT PRIMARY KEY,
    workspace_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (workspace_id) REFERENCES workspaces(workspace_id) ON DELETE CASCADE
);

-- env variables

CREATE TABLE environment_variables (
    var_id INT AUTO_INCREMENT PRIMARY KEY,
    env_id INT NOT NULL,
    key_name VARCHAR(100) NOT NULL,
    value TEXT,
    is_secret BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (env_id) REFERENCES environments(env_id) ON DELETE CASCADE
);

-- History / Request Executions


CREATE TABLE request_executions (
    exec_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    user_id INT NOT NULL,
    status_code INT,
    response_body TEXT,
    executed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (request_id) REFERENCES requests(request_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO Users(name , email , password)
VALUES('Riya Sharma', 'riya@example.com', 'pass456'),
('Amit Verma', 'amit@example.com', 'pass789'),
('Sneha Gupta', 'sneha@example.com', 'pass101'),
('Raj Patel', 'raj@example.com', 'pass202');

select * from workspaces;

INSERT INTO workspaces (name, description, owner_id) VALUES
('E-commerce APIs', 'Workspace for developing and testing APIs of shoe e-commerce project', 1),
('EasyStays APIs','workspace for travel app',2),
('Razorpay-clone APIs', 'workspace for razorpay',2),
('spotify-clone','for spotify',3),
('college-project','for college project',4),
('weather-App','for weather app',5),
('portfolio-website','for portfolio-website',6),
('chat-APP','for chat-app',6),
('MoviesVisa', 'for movies',7);

INSERT INTO workspace_users (workspace_id, user_id, role) VALUES
(1, 1, 'admin'),
(2,2,'editor'),
(3,2,'viewer'),
(4,3,'admin'),
(5,4,'editor'),
(6,5,'admin'),
(7,6,'editor'),
(8,6,'viewer'),
(9,7,'admin');

select * from Users;

INSERT INTO Collections (workspace_id, name) VALUES
(1, 'Product APIs'),
(2,'user_auth APIs'),
(3,'payment APIS'),
(4,'testing playlist APIs'),
(4,'user_auth APIs'),
(5,'student APIS'),
(5,'college details APIs'),
(6,'weather APIS'),
(6,'location APIs'),
(7,'portfolio APIs'),
(8,'message APIs'),
(9,'testing movies apis');

INSERT INTO requests (collection_id, name, method, url, body) VALUES

(1, 'Get all products', 'GET', 'https://api.shoex.com/products', NULL),
(1, 'Create new product', 'POST', 'https://api.shoex.com/products', '{ "name": "Sneakers", "price": 2999 }'),
(1, 'Update product', 'PUT', 'https://api.shoex.com/products/1', '{ "price": 2799 }'),
(1, 'Delete product', 'DELETE', 'https://api.shoex.com/products/1', NULL),


(2, 'User Signup', 'POST', 'https://api.shoex.com/auth/signup', '{ "email": "user@example.com", "password": "pass123" }'),
(2, 'User Login', 'POST', 'https://api.shoex.com/auth/login', '{ "email": "user@example.com", "password": "pass123" }'),


(11, 'Send Message', 'POST', 'https://api.chatapp.com/messages', '{ "to": "user123", "message": "Hello!" }'),
(11, 'Get Messages', 'GET', 'https://api.chatapp.com/messages?chat_id=1', NULL),

(8, 'Get delhi weather', 'GET', 'https://api.weather.com/location=delhi', NULL),

(3, 'Create Payment', 'POST', 'https://api.payment.com/payments', '{ "amount": 500, "currency": "INR" }'),
(3, 'Get Payment Status', 'GET', 'https://api.payment.com/payments/101', NULL);

INSERT INTO request_headers (request_id, key_name, value) VALUES
-- E-commerce APIs
(1, 'Accept', 'application/json'),
(2, 'Content-Type', 'application/json'),
(2, 'Authorization', 'Bearer {{auth_token}}'),
(3, 'Content-Type', 'application/json'),

-- User Signup/Login APIs
(5, 'Content-Type', 'application/json'),
(6, 'Content-Type', 'application/json'),

-- Chat App APIs
(7, 'Content-Type', 'application/json'),
(7, 'Authorization', 'Bearer {{chat_token}}'),
(8, 'Accept', 'application/json'),

-- Weather App
(9, 'Accept', 'application/json'),
(9, 'x-api-key', '{{weather_api_key}}'),

-- Payment APIs
(10, 'Content-Type', 'application/json'),
(10, 'Authorization', 'Bearer {{payment_api_key}}'),
(11, 'Accept', 'application/json');

INSERT INTO request_parameters (request_id, key_name, value) VALUES
-- E-commerce APIs
(1, 'category', 'shoes'),
(1, 'limit', '20'),
(3, 'product_id', '101'),

-- Chat App
(7, 'chat_id', 'ch789'),
(8, 'limit', '100'),

-- Weather App
(9, 'city', 'Delhi'),
(9, 'units', 'metric'),

-- Payment APIs
(10, 'amount', '5000'),
(10, 'currency', 'INR'),
(11, 'payment_id', '101');

INSERT INTO environments (workspace_id, name) VALUES
-- E-commerce APIs workspace (workspace_id=1)
(1, 'Development'),
(1, 'Production'),

-- EasyStays APIs workspace (workspace_id=2)
(2, 'QA'),

-- Razorpay-clone APIs workspace (workspace_id=3)
(3, 'Staging'),

-- Chat App workspace (workspace_id=6)
(6, 'Development'),

-- Weather App workspace (workspace_id=6)
(6, 'Production');

-- E-commerce Development
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(1, 'base_url', 'https://dev.shoex.com'),
(1, 'auth_token', 'dev-token-123');

-- E-commerce Production
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(2, 'base_url', 'https://shoex.com'),
(2, 'auth_token', 'prod-token-456');

-- EasyStays QA
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(3, 'base_url', 'https://qa.easystays.com');

-- Razorpay Staging
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(4, 'base_url', 'https://staging.razorpay.com'),
(4, 'payment_api_key', 'staging-key-789');

-- Chat App Development
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(5, 'base_url', 'https://dev.chatapp.com'),
(5, 'chat_token', 'chat-dev-123');

-- Weather App Production
INSERT INTO environment_variables (env_id, key_name, value) VALUES
(6, 'base_url', 'https://api.weather.com'),
(6, 'weather_api_key', 'weather-prod-456');

INSERT INTO request_executions (request_id, user_id, status_code, response_body) VALUES
-- E-commerce APIs
(1, 1, 200, '[{"id":1,"name":"Shoes"}]'),
(2, 1, 201, '{"id":2,"name":"Sneakers"}'),
(3, 1, 200, '{"message":"Product updated"}'),

-- Chat App
(7, 2, 200, '{"message":"Hello!"}'),
(8, 2, 200, '[{"id":101,"text":"Hello"}]'),

-- Weather App
(9, 5, 200, '{"city":"Delhi","temp":32,"unit":"C"}'),

-- Payment API
(10, 2, 201, '{"transaction_id":101,"status":"initiated"}'),
(11, 2, 200, '{"transaction_id":101,"status":"success"}');


SELECT * FROM requests;
------------------------------------------------------------------------------------------------------------------
-- Question 1

Select r.request_id , r.name AS request_name  , r.method , r.url 
FROM requests r 
JOIN Collections c ON r.collection_id = c.collection_id
JOIN workspaces w ON c.workspace_id = w.workspace_id
JOIN users u ON w.owner_id = u.user_id
WHERE u.user_id = 1;

-- Question 2

SELECT *
FROM requests
WHERE method = 'POST';

-- Question 3
SELECT c.collection_id, 
       c.name AS collection_name, 
       COUNT(r.request_id) AS total_requests
FROM collections c
LEFT JOIN requests r ON c.collection_id = r.collection_id
GROUP BY c.collection_id, c.name;

select * from requests;
select * from Users;

-- Question 4

SELECT u.user_id,
       u.name,
       COUNT(c.collection_id) AS total_collections
FROM users u
JOIN workspaces w ON u.user_id = w.owner_id
JOIN collections c ON w.workspace_id = c.workspace_id
GROUP BY u.user_id, u.name;

-- Question 5

SELECT c.collection_id,
       c.name AS collection_name,
       w.name AS workspace_name,
       u.name AS owner_name
FROM collections c
JOIN workspaces w ON c.workspace_id = w.workspace_id
JOIN users u ON w.owner_id = u.user_id;

-- Question 6

SELECT e.env_id,
       e.name AS environment_name,
       ev.key_name,
       ev.value,
       ev.is_secret
FROM environments e
JOIN environment_variables ev ON e.env_id = ev.env_id
WHERE e.workspace_id = 2; 

-- Question 7

SELECT u.user_id, u.name
FROM users u
LEFT JOIN workspaces w ON u.user_id = w.owner_id
LEFT JOIN collections c ON w.workspace_id = c.workspace_id
LEFT JOIN requests r ON c.collection_id = r.collection_id
WHERE r.request_id IS NULL;
 
 -- Question 8
 SELECT re.exec_id,
       r.name AS request_name,
       r.method,
       r.url,
       re.status_code,
       re.executed_at
FROM request_executions re
JOIN requests r ON re.request_id = r.request_id
WHERE re.user_id = 1   -- replace 1 with the user you want
ORDER BY re.executed_at DESC
LIMIT 5;

-- Question 9

SELECT w.workspace_id,
       w.name AS workspace_name,
       COUNT(r.request_id) AS total_requests
FROM workspaces w
JOIN collections c ON w.workspace_id = c.workspace_id
JOIN requests r ON c.collection_id = r.collection_id
GROUP BY w.workspace_id, w.name
ORDER BY total_requests DESC
LIMIT 1;

-- Question 10

SELECT DISTINCT c.collection_id,
       c.name AS collection_name
FROM collections c
JOIN requests r ON c.collection_id = r.collection_id
WHERE r.method = 'DELETE';


Use mysql_student;
select * from Users;
SHOW tables;
select * from requests;

