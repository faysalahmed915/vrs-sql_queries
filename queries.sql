-- User Table
create type user_role as enum ('Admin', 'Customer');

create table
    Users (
        user_id serial primary key,
        name varchar(50) not null,
        email varchar(50) unique not null,
        phone varchar(20) not null,
        password varchar(255) not null,
        role user_role not null default 'Customer'
    );

-- Vehicle Table
create type vehicle_category as enum ('car', 'bike', 'truck', 'van');

create type vehicle_status as enum ('available', 'rented', 'maintenance');

create table
    Vehicles (
        vehicle_id serial primary key,
        name varchar(50) not null,
        type vehicle_category not null,
        model integer not null,
        registration_number varchar(50) unique,
        rental_price numeric(10, 2) not null,
        status vehicle_status default 'available'
    );

-- Booking Table
create type booking_status as enum ('pending', 'confirmed', 'completed', 'cancelled');

create table
    Bookings (
        booking_id serial primary key,
        user_id integer references Users (user_id) on delete cascade,
        vehicle_id integer references Vehicles (vehicle_id) on delete cascade,
        start_date date not null,
        end_date date not null,
        status booking_status default 'pending',
        total_cost numeric(10, 2) not null
    );

-- Query 1: JOIN
select
    booking_id,
    u.name as customer_name,
    v.name as vehicle_name,
    start_date,
    end_date,
    b.status
from
    bookings as b
    inner join Users as u on u.user_id = b.user_id
    inner join Vehicles as v on v.vehicle_id = b.vehicle_id;

-- Query 2: EXISTS
select
    *
from
    vehicles as v
where
    not exists (
        select
            1
        from
            bookings as b
        where
            b.vehicle_id = v.vehicle_id
    );

-- Query 3: WHERE
select
    *
from
    vehicles
where
    status = 'available'
    and type = 'car';

-- Query 4: GROUP BY and HAVING
select
    v.name as vehicle_name,
    count(*) as total_bookings
from
    bookings as b
    join vehicles as v on b.vehicle_id = v.vehicle_id
group by
    v.name
having
    count(*) > 2;