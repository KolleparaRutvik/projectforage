– Financial System Data Model

CREATE TABLE FinancialAdvisor ( advisor_id INT PRIMARY KEY
AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(150) UNIQUE
NOT NULL );

CREATE TABLE Client ( client_id INT PRIMARY KEY AUTO_INCREMENT, name
VARCHAR(100) NOT NULL, advisor_id INT, FOREIGN KEY (advisor_id)
REFERENCES FinancialAdvisor(advisor_id) ON DELETE CASCADE );

CREATE TABLE Portfolio ( portfolio_id INT PRIMARY KEY AUTO_INCREMENT,
client_id INT UNIQUE, FOREIGN KEY (client_id) REFERENCES
Client(client_id) ON DELETE CASCADE );

CREATE TABLE Security ( security_id INT PRIMARY KEY AUTO_INCREMENT, name
VARCHAR(100) NOT NULL, category VARCHAR(50), purchase_date DATE,
purchase_price DECIMAL(12,2), quantity INT, portfolio_id INT, FOREIGN
KEY (portfolio_id) REFERENCES Portfolio(portfolio_id) ON DELETE CASCADE
);
