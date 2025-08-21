-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

-- CREATE TABLE schemas
CREATE TABLE `users` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `username` VARCHAR(32) NOT NULL UNIQUE,
    `password` VARCHAR(50) NOT NULL,
    `name` VARCHAR(100) NOT NULL, 
    `email` VARCHAR(100) NOT NULL,
    `birthday` DATE NOT NULL,
    `contact_number` VARCHAR(15) NOT NULL,
    `address` VARCHAR(100) NOT NULL,
    `credits` MEDIUMINT NOT NULL DEFAULT 0,

    PRIMARY KEY(`id`)

);

CREATE TABLE `tasks` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL UNIQUE,
    `description` TEXT NOT NULL, 
    `reward_credits` SMALLINT NOT NULL,

    PRIMARY KEY(`id`)
);

CREATE TABLE `rewards` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL UNIQUE,
    `required_credits` SMALLINT NOT NULL,

    PRIMARY KEY(`id`)
);

CREATE TABLE `organizations` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL UNIQUE,
    `description` TEXT NOT NULL,
    `donation_received` BIGINT NOT NULL,

    PRIMARY KEY(`id`)
);

CREATE TABLE `pets` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `user_id` INT UNSIGNED,
    `name` VARCHAR(32) NOT NULL DEFAULT 'Maple',
    `level` SMALLINT UNSIGNED NOT NULL DEFAULT 1,
    `task_numerator` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    `task_denominator` SMALLINT UNSIGNED NOT NULL DEFAULT 1,

    PRIMARY KEY(`id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

CREATE TABLE `user_carbon_footprint` (
    `user_id` INT UNSIGNED,
    `commuting_method` ENUM('car', 'motorcycle', 'bicycle', 'public transport', 'walking') NOT NULL DEFAULT 'walking',
    `distance_traveled_per_day` MEDIUMINT NOT NULL DEFAULT 0,
    `vehicle_fuel_type` ENUM('gasoline', 'diesel', 'electric', 'hybrid', 'no vehicle') NOT NULL DEFAULT 'no vehicle',
    `carpooling` ENUM('yes', 'no') NOT NULL DEFAULT 'no',
    `flights_per_year` SMALLINT NOT NULL DEFAULT 0,
    `household_size` SMALLINT NOT NULL DEFAULT 1,
    `electricity_per_month` MEDIUMINT NOT NULL DEFAULT 0,
    `energy_source` ENUM('coal', 'natural gas', 'solar', 'wind', 'hydro') NOT NULL DEFAULT 'coal',
    `diet_type` ENUM('vegan', 'vegetarian', 'heavy meat eater', 'pescetarian', 'omnivore') NOT NULL DEFAULT 'omnivore',
    `red_meat_meals_per_day` SMALLINT NOT NULL DEFAULT 0, 
    `shopping_frequency` ENUM('rarely', 'daily', 'weekly', 'monthly', 'yearly') NOT NULL DEFAULT 'rarely',
    `plastic_per_week` MEDIUMINT NOT NULL DEFAULT 0,
    `transportation_total` INT NOT NULL DEFAULT 0,
    `energy_total` INT NOT NULL DEFAULT 0,
    `food_total` INT NOT NULL DEFAULT 0,
    `shopping_waste_total` INT NOT NULL DEFAULT 0,

    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

-- Junction Tables

CREATE TABLE `user_tasks`(
    `user_id` INT UNSIGNED,
    `task_id` INT UNSIGNED,
    `status` ENUM('not started', 'in progress', 'completed') NOT NULL DEFAULT 'not started',

    PRIMARY KEY(`user_id`, `task_id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY(`task_id`) REFERENCES `tasks`(`id`) ON DELETE CASCADE
);

CREATE TABLE `redeemed_rewards` (
    `user_id` INT UNSIGNED,
    `reward_id` INT UNSIGNED,
    `date` DATE NOT NULL DEFAULT (CURRENT_DATE),

    PRIMARY KEY(`user_id`, `reward_id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY(`reward_id`) REFERENCES `rewards`(`id`) ON DELETE CASCADE
);

CREATE TABLE `user_donations`(
    `user_id` INT UNSIGNED,
    `organization_id` INT UNSIGNED,
    `amount` BIGINT NOT NULL DEFAULT 10,
    `date` DATE NOT NULL DEFAULT (CURRENT_DATE),

    PRIMARY KEY(`user_id`, `organization_id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY(`organization_id`) REFERENCES `organizations`(`id`) ON DELETE CASCADE
);

-- CREATE INDEX for optimization
CREATE INDEX `idx_usernames` ON `users`(`username`);

CREATE INDEX `idx_task_names` ON `tasks`(`name`);

CREATE INDEX `idx_user_tasks_user_id` ON `user_tasks`(`user_id`);
CREATE INDEX `idx_user_tasks_task_id` ON `user_tasks`(`task_id`);

CREATE INDEX `idx_redeemed_rewards_user_id` ON `redeemed_rewards`(`user_id`);
CREATE INDEX `idx_redeemed_rewards_reward_id` ON `redeemed_rewards`(`reward_id`);

CREATE INDEX `idx_user_donations_user_id` ON `user_donations`(`user_id`);
CREATE INDEX `idx_user_donations_org_id` ON `user_donations`(`organization_id`);

-- Trigger for inserting default values for pet and user_carboon_footprint after insertion of a new user
delimiter //
CREATE TRIGGER `after_user_insert`
AFTER INSERT ON `users`
FOR EACH ROW
BEGIN
    INSERT INTO `pets` (`user_id`) VALUES (NEW.`id`);
    INSERT INTO `user_carbon_footprint` (`user_id`) VALUES (NEW.`id`);
END//

delimiter ;

-- Procedure that assigns task to a user
delimiter //
CREATE PROCEDURE `assign_task_to_user`(IN `in_user_id` INT, `in_task_id` INT)
BEGIN 
    IF EXISTS (SELECT 1 FROM `users` WHERE `id` = `in_user_id`) and
        EXISTS (SELECT 1 FROM `tasks` WHERE `id` = `in_task_id`) THEN

        INSERT INTO `user_tasks` (`user_id`, `task_id`) 
        VALUES (`in_user_id`, `in_task_id`);
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User or task not found';
    END IF;
END//
delimiter ;

-- Procedure that allows a user to redeem rewards, with appropriate reflection of credits (in-app currency)
delimiter //
CREATE PROCEDURE `redeem_reward`(IN `in_user_id` INT, IN `in_reward_id` INT)
BEGIN 
    DECLARE user_credits INT;
    DECLARE reward_required_credits SMALLINT;
    
    IF EXISTS (SELECT 1 FROM `users` WHERE `id` = `in_user_id`) 
       AND EXISTS (SELECT 1 FROM `rewards` WHERE `id` = `in_reward_id`) THEN

        SELECT `credits` INTO user_credits FROM `users` WHERE `id` = `in_user_id`;
        SELECT `required_credits` INTO reward_required_credits FROM `rewards` WHERE `id` = `in_reward_id`;

        SELECT user_credits AS "User Credits", reward_required_credits AS "Required Credits";

        IF user_credits >= reward_required_credits THEN
                
            UPDATE `users`
            SET `credits` = `credits` - reward_required_credits
            WHERE `id` = `in_user_id`;

            INSERT INTO `redeemed_rewards` (`user_id`, `reward_id`)
            VALUES (`in_user_id`, `in_reward_id`);

        ELSE
            -- Not enough credits
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Not enough credits to redeem the reward';
        END IF;

    ELSE
        -- User or reward does not exist
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User or reward not found';
    END IF;
    
END//
delimiter ;

-- Procedure that allows user to donate to organizations (real money, not in-app currency)
delimiter //
CREATE PROCEDURE `donate` (IN `in_user_id` INT, IN `in_organization_id` INT, IN `in_amount` BIGINT)
BEGIN
    IF EXISTS (SELECT 1 FROM `users` WHERE `id` = `in_user_id`)
        AND EXISTS (SELECT 1 FROM `organizations` WHERE `id` = `in_organization_id`) THEN

        INSERT INTO `user_donations` (`user_id`, `organization_id`, `amount`)
        VALUES (`in_user_id`, `in_organization_id`, `in_amount`);

        UPDATE `organizations`
        SET `donation_received` = `donation_received` + `in_amount`
        WHERE `id` = `in_organization_id`;

    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User or organization not found';
    END IF;
END//
delimiter ;

-- Views that can be useful when interacting with junction tables
CREATE VIEW `view_all_tasks_of_users` AS
SELECT `username`, `tasks`.`name` AS `task_name`, status
FROM `users` 
INNER JOIN `user_tasks` ON `users`.`id` = `user_tasks`.`user_id`
INNER JOIN `tasks` ON `tasks`.`id` = `user_tasks`.`task_id`;

CREATE VIEW `view_redeemed_rewards_history` AS
SELECT `username`, `rewards`.`name` AS `reward`, `redeemed_rewards`.`date` AS `date`
FROM `users`
INNER JOIN `redeemed_rewards` ON `users`.`id` = `redeemed_rewards`.`user_id`
INNER JOIN `rewards` ON `rewards`.`id` = `redeemed_rewards`.`reward_id`;

CREATE VIEW `view_donations_history` AS
SELECT `username`, `organizations`.`name` AS `organization`, `amount`, `date`
FROM `users`
INNER JOIN `user_donations` ON `users`.`id` = `user_donations`.`user_id`
INNER JOIN `organizations` ON `organizations`.`id` = `user_donations`.`organization_id`;