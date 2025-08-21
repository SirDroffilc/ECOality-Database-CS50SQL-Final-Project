-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

-- Sample INSERT queries:
INSERT INTO `tasks` (`name`, `description`, `reward_credits`)
VALUES
    ('Participate in a nearby tree planting event', 'Participate in a nearby tree planting event', 20),
    ('Refill at Zero-Waste Stores', 'Refill at Zero-Waste Stores', 15),
    ('Use public transportation once a day', 'Use public transportation once a day', 10),
    ('Switch to LED Bulbs', 'Switch to LED Bulbs', 20),
    ('Use Renewable Energy', 'Use Renewable Energy', 50);

INSERT INTO `organizations` (`name`, `description`, `donation_received`)
VALUES
    ('Women Empowerment Society', 'Society', 100000),
    ('Prosthetics for Amputees Fundraising', 'Fundraising', 25000),
    ('Assistance for People in Need Charity', 'Charity', 10000),
    ('Cancer Help Charity', 'Charity', 10000);

INSERT INTO `rewards` (`name`, `required_credits`)
VALUES
    ('Grocery Coupons', 150),
    ('School Supplies', 100),
    ('500 Peso Cash', 750),
    ('5kg of Rice', 700);

INSERT INTO `users` (`username`, `password`, `name`, `email`, `birthday`, `contact_number`, `address`, `credits`)
VALUES
    ('john_doe', 'hashed_password_1', 'John Doe', 'john@example.com', '1995-06-15', '09123456789', '123 Elm Street, Manila', 0),
    ('jane_smith', 'hashed_password_2', 'Jane Smith', 'jane@example.com', '1998-09-25', '09234567890', '456 Oak Street, Cebu', 0),
    ('mike_tyson', 'hashed_password_3', 'Mike Tyson', 'mike@example.com', '1986-07-02', '09345678901', '789 Pine Street, Davao', 0),
    ('alice_wonder', 'hashed_password_4', 'Alice Wonder', 'alice@example.com', '2000-12-10', '09456789012', '101 Maple Street, Baguio', 0),
    ('charlie_brown', 'hashed_password_5', 'Charlie Brown', 'charlie@example.com', '1993-03-05', '09567890123', '202 Birch Street, Quezon City', 0),
    ('ben_ten', 'hashed_password_6', 'Ben Tennyson', 'ben@example.com', '2001-08-10', '09111222334', '123 Hero Street, Manila', 0),
    ('gwen_ten', 'hashed_password_7', 'Gwen Tennyson', 'gwen@example.com', '2001-09-15', '09222333445', '234 Magic Lane, Cebu', 0),
    ('kevin_levin', 'hashed_password_8', 'Kevin Levin', 'kevin@example.com', '2000-04-05', '09333444556', '345 Alien Street, Davao', 0),
    ('rick_sanchez', 'hashed_password_9', 'Rick Sanchez', 'rick@example.com', '1970-01-20', '09444555667', '678 Science Lab, Baguio', 0),
    ('morty_smith', 'hashed_password_10', 'Morty Smith', 'morty@example.com', '2005-11-02', '09555666778', '789 Wubba Street, Quezon City', 0),
    ('saitama_opm', 'hashed_password_11', 'Saitama', 'saitama@example.com', '1988-07-14', '09666777889', '999 Punch Road, Manila', 0),
    ('genos_cyborg', 'hashed_password_12', 'Genos', 'genos@example.com', '1997-02-21', '09777888990', '111 Cyber Street, Cebu', 0),
    ('eren_yeager', 'hashed_password_13', 'Eren Yeager', 'eren@example.com', '2002-03-30', '09888999001', '222 Titan Lane, Davao', 0),
    ('levi_ackerman', 'hashed_password_14', 'Levi Ackerman', 'levi@example.com', '1985-12-25', '09999000112', '333 Clean Street, Baguio', 0),
    ('mikasa_yeager', 'hashed_password_15', 'Mikasa Ackerman', 'mikasa@example.com', '2002-04-10', '09100111223', '444 Blade Street, Quezon City', 0),
    ('naruto_uzumaki', 'hashed_password_16', 'Naruto Uzumaki', 'naruto@example.com', '1999-10-10', '09211222334', '555 Hokage Street, Manila', 0),
    ('sasuke_uchiha', 'hashed_password_17', 'Sasuke Uchiha', 'sasuke@example.com', '1999-07-23', '09322333445', '666 Sharingan Avenue, Cebu', 0),
    ('sakura_haruno', 'hashed_password_18', 'Sakura Haruno', 'sakura@example.com', '1999-03-28', '09433444556', '777 Medical Lane, Davao', 0),
    ('hinata_hyuga', 'hashed_password_19', 'Hinata Hyuga', 'hinata@example.com', '1999-12-27', '09544555667', '888 Gentle Fist Street, Baguio', 0),
    ('kakashi_hatake', 'hashed_password_20', 'Kakashi Hatake', 'kakashi@example.com', '1980-09-15', '09655666778', '999 Copy Ninja Road, Quezon City', 0),
    ('ford_torion', 'hashed_password_21', 'Ford Torion', 'ford@example.com', '2004-09-28', '09090909090', 'Barangay 99, Caloocan City', 10000);

-- SAMPLE PROCEDURE CALLS:
CALL `assign_task_to_user`(1, 1);
CALL `assign_task_to_user`(1, 3);
CALL `assign_task_to_user`(2, 2);
CALL `assign_task_to_user`(1, 2);

CALL `redeem_reward`(1, 1);
CALL `redeem_reward`(21, 1);

CALL `donate`(5, 1, 5000);
CALL `donate`(1, 3, 10000);

-- SAMPLE SELECT queries 
SELECT * FROM `view_all_tasks_of_users`;
SELECT * FROM `view_redeemed_rewards_history`;
SELECT * FROM `view_donations_history`;

SELECT `username`, `credits` FROM `users`;
SELECT * FROM `tasks`;


