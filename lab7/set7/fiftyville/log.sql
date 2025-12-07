-- Keep a log of any SQL queries you execute as you solve the mystery.


--Finding the id and the description of the report
select *
from crime_scene_reports
where year = '2023'
and month ='7' 
and day = '28' 
and street = 'Humphrey Street';

--Found report with id 295
select * 
from crime_scene_reports 
where id = 295;


-- Finding the interviews
select * 
from interviews 
where transcript like '%bakery%' 
and month ='7';


-- Finding the logs within ten minutes
select * 
from bakery_security_logs 
where year = '2023' and month ='7' 
and day = '28' and hour = '10' and minute between '5' and '25' 
and activity = 'exit';

--Finding the withdrawals on atms on Leggett Street

select * 
from atm_transactions 
where year = '2023' and month ='7' and day = '28' 
and transaction_type = 'withdraw' and atm_location = 'Leggett Street';


-- Finding the call they mentione din the interview

select * 
from phone_calls 
where year = '2023' 
and month ='7' and day = '28' 
and duration < 60;


--Finding the main suspects
select * 
from people 
where phone_number in (select caller 
						from phone_calls 
						where year = '2023' 
						and month ='7' and day = '28' 
						and duration < 60)
 and license_plate in (select license_plate 
						from bakery_security_logs 
						where year = '2023' and month ='7' and day = '28' 
						and hour = '10' and minute between '5' and '25' and activity = 'exit');

 -- Finding the earliest flight going out of fiftyville tomorrow
select * from airports;

select * 
from flights 
where origin_airport_id = 8 and year ='2023' 
and month ='7' and day = '29' order by hour;

select * from flights where id = 36;

select * from passengers where flight_id = 36;



--Finding the person id
select person_id
from bank_accounts
where account_number in (
                        select account_number from atm_transactions
                        where year = '2023' and month ='7' and day = '28'
                        and transaction_type = 'withdraw' and atm_location = 'Leggett Street')
and person_id in (
                    select pe.id from passengers p join people pe on p.passport_number = pe.passport_number
                    where flight_id = 36 and phone_number in (select caller from phone_calls where year = '2023' and month ='7' and day = '28' and duration < 60)
                    and license_plate in (select license_plate from bakery_security_logs where year = '2023' and month ='7' and day = '28' and hour = '10'
                    and minute between '5' and '25' and activity = 'exit'));


-- The thief
select * 
from people 
where id ='686048';

--Finding his accomplice
select * 
from phone_calls 
where year = '2023' and month ='7' and day = '28' 
and duration < 60
and caller = '(367) 555-5533';

--His accomplice
select * 
from people 
where phone_number = '(375) 555-8161';


-- We know its New York City

select * 
from flights f 
join airports a on f.destination_airport_id = a.id
where f.id = 36;

