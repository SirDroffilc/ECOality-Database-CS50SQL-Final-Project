# CS50SQL Final Project Design Document

By Clifford Roy E. Torion

Video overview: <[YouTube Link](https://youtu.be/TdquEWE2e6s)>

## Scope

ECOality is an app prototype that my team presented on a UI/UX Hackathon. In a nutshell, ECOality is a carbon footprint tracking and rewards app that helps users reduce their environmental impact through personalized emissions tracking, eco-friendly task suggestions, and incentive-based rewards. This database is a possible implementation for this same app. It includes data representations about the users, tasks, rewards, and organizations. The users' billing information is not included in this database.

## Functional Requirements

Users of this database can query for data about the personal information of users, carbon-footprint related activities of users, organizations, history of donations, history of redeemed rewards, as well as the corresponding credits for each task and reward. The users of this database can use the stored procedures for easier assignment of tasks to the users, donation to organizations, and claiming of rewards. Finally, they can also take advantage of views created for easier querying when dealing with junction tables.

## Representation

### Entities

In this section you should answer the following questions:

- Which entities will you choose to represent in your database?
- What attributes will those entities have?
- Why did you choose the types you did?
- Why did you choose the constraints you did?

#### **Users** 
The `users` table includes: 
- `id`, which specifies the unique ID for the user as an `INT`. This column has the `UNSIGNED` `AUTO_INCREMENT` `PRIMARY KEY` constraints applied. 
- `username`, which specifies the name that will appear in the app as a `VARCHAR`. This column has `NOT NULL` and `UNIQUE` constraints, as it should have a value and no user should have the same username. 
- `password`, which specifies the password of the user as a `VARCHAR`. This column has `NOT NULL` constraint.
- `name`, which specifies the real name of the user as a `VARCHAR`. This column has `NOT NULL` constraint.
- `email`, which specifies the email of the user as a `VARCHAR`. This column has `NOT NULL` constraint.
- `birthday`, which specifies the birth date of the user as a `DATE`. This column has `NOT NULL` constraint.
- `contact_number`, which specifies the contact number of the user as a `VARCHAR`. This column has `NOT NULL` constraint. 
- `address`, which specifies the geological address of the user as a `VARCHAR`. This column has `NOT NULL` constraint.
- `credits`, which specifies the current amount of in-app currency the user has as a `MEDIUMINT`. This column has `NOT NULL` constraint and a `DEFAULT` value of 0.

#### **Pets**
The `pets` table includes:

- `id`, which specifies the unique ID for the pet as an `INT`. This column has the `UNSIGNED` `AUTO_INCREMENT` `PRIMARY` `KEY` constraints applied.

- `user_id`, which specifies the ID of the user who owns the pet as an `INT` UNSIGNED. This column has a `FOREIGN KEY `constraint referencing the users table, with `ON DELETE CASCADE` to remove associated pets when a user is deleted.

- `name`, which specifies the `name` of the pet as a `VARCHAR`. This column has a default value of 'Maple'.

- `level`, which specifies the pet’s level as a `SMALLINT` `UNSIGNED`. This column has a `NOT NULL` constraint and defaults to 1.

- `task_numerator`, which specifies the number of completed tasks required to level up as a `SMALLINT` `UNSIGNED`. This column has a `NOT NULL` constraint and defaults to 0.

- `task_denominator`, which specifies the total number of tasks needed to level up as a `SMALLINT UNSIGNED`. This column has a `NOT NULL` constraint and defaults to 1.

#### **User Carbon Footprint Data**
The `user_carbon_footprint` table includes:

- `user_id`, which specifies the unique ID of the user whose carbon footprint data is stored. This column has a `FOREIGN KEY` constraint referencing the users table, with `ON DELETE CASCADE`.

- `commuting_method`, which specifies the primary commuting method of the user as an `ENUM`. Default is '`walking`'.

- `distance_traveled_per_day`, which specifies the daily distance traveled by the user as a `MEDIUMINT`. Default is `0`.

- `vehicle_fuel_type`, which specifies the type of fuel used by the user's vehicle as an `ENUM`. Default is `'no vehicle'`.

- `carpooling`, which indicates whether the user carpools as an `ENUM`. Default is `'no'`.

- `flights_per_year`, which specifies the number of flights the user takes per year as a `SMALLINT`. Default is `0`.

- `household_size`, which specifies the number of people in the user’s household as a `SMALLINT`. Default is `1`.

- `electricity_per_month`, which specifies the monthly electricity consumption as a `MEDIUMINT`. Default is `0`.

- `energy_source`, which specifies the user's primary energy source as an `ENUM`. Default is `'coal'`.

- `diet_type`, which specifies the user's diet as an ENUM. Default is `'omnivore'`.

- `red_meat_meals_per_day`, which specifies the number of red meat meals consumed daily as a `SMALLINT`. Default is `0`.

- `shopping_frequency`, which specifies how often the user shops as an `ENUM`. Default is `'rarely'`.

- `plastic_per_week`, which specifies the amount of plastic waste generated weekly as a `MEDIUMINT`. Default is `0`.

- `transportation_total`, which specifies the total carbon footprint from transportation as an `INT`. Default is `0`.

- `energy_total`, which specifies the total carbon footprint from energy consumption as an `INT`. Default is `0`.

- `food_total`, which specifies the total carbon footprint from food consumption as an `INT`. Default is `0`.

- `shopping_waste_total`, which specifies the total carbon footprint from shopping and waste production as an `INT`. Default is `0`.

#### **Tasks**
The tasks table includes:

- `id`, which specifies the unique ID for the task as an `INT`. This column has the `UNSIGNED` `AUTO_INCREMENT` `PRIMARY KEY` constraints applied.

- `name`, which specifies the name of the task as a `VARCHAR`. This column has a `NOT NULL` and `UNIQUE` constraint.

- `description`, which specifies the details of the task as a `TEXT`. This column has a `NOT NULL` constraint.

- `reward_credits`, which specifies the number of credits a user earns upon completing the task as a `SMALLINT`. This column has a `NOT NULL` constraint.

#### **Rewards**
The rewards table includes:

- `id`, which specifies the unique ID for the reward as an `INT`. This column has the `UNSIGNED` `AUTO_INCREMENT` `PRIMARY KEY` constraints applied.

- `name`, which specifies the name of the reward as a `VARCHAR`. This column has a `NOT NULL` and `UNIQUE` constraint.

- `required_credits`, which specifies the number of credits needed to claim the reward as a `SMALLINT`. This column has a `NOT NULL` constraint.

#### **Organizations**
The organizations table includes:

- `id`, which specifies the unique ID for the organization as an `INT`. This column has the `UNSIGNED` `AUTO_INCREMENT` `PRIMARY KEY` constraints applied.

- `name`, which specifies the name of the organization as a `VARCHAR`. This column has a `NOT NULL` and `UNIQUE` constraint.

- `description`, which specifies the details about the organization as a `TEXT`. This column has a `NOT NULL` and `UNIQUE` constraint.

- `donation_received`, which specifies the total amount of donations received by the organization as a `BIGINT`. This column has a `NOT NULL` and `UNIQUE` constraint.

### Relationships
The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](ecoality-database-erd.png)

- `users` table has a one-to-one relationship with `pets` table and `user_carbon_footprint` table. This means that each user can only have one pet and one set of carbon footprint data.
- `users` table and tasks table are connected through the `user_tasks` junction table. `users` table and `tasks` table has a many-to-many relationship. This means that each user can have multiple tasks and each task may be assigned to multiple users.
- `users` table and rewards table are connected through `redeemed_rewards` junction table. `users` table and rewards table has a many-to-many relationship. This means that each user can redeem multiple rewards and each reward can be redeemed by multiple users.
- `users` table and organizations table are connected through `user_donations` junction table. `users` table and organizations table has a many-to-many relationship. This means that each user can donate to multiple organizations and each organization can receive donations from multiple users.

## Optimizations

The below are the indexes created for optimization:
- `idx_usernames`, which creates an index on `users`.`username`, for faster querying when dealing with usernames.
- `idx_task_names`, which creates an index on `tasks`.`name`, for faster querying when dealing with tasks' names.
- `idx_user_tasks_user_id`, `idx_user_tasks_task_id`, `idx_redeemed_rewards_user_id`, `idx_redeemed_rewards_reward_id`, `idx_user_donations_user_id`, `idx_user_donations_org_id`, are indexes created on corresponding junction tables for faster querying when joining the `users`, `tasks`, `rewards`, and `organizations` tables.

The below are the views created for optimization:
- `view_all_tasks_of_users`, which joins `users` and `tasks` table that displays the users' username, task name, and status of each task. 
- `view_redeemed_rewards_history`, which joins `users` and `rewards` table that displays the users' username, reward name, as well as the date the user redeemed the reward. 
- `view_donations_history`, which joins `users` and `organizations` table that displays the users' username, the organization name, the amount of money the user donated to the organization, as well as the date the user donated. 

## Limitations

The database has limitations in tracking user roles, task completion history, reward redemptions, and detailed pet progression, making it less effective for handling complex interactions and dynamic sustainability metrics. Additionally, it may struggle to represent evolving carbon footprint behaviors, social engagement features, and organization impact tracking without further extensions.
