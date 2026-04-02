INSERT INTO "with end_date as (with cohort_date as (
-- Очистка и приведение типов данных
select 
	u.promo_signup_flag ,
	u.user_id,
	u.signup_source,
	-- Преоброзование формата даты регистрации
	case 
	 	when replace(replace(replace(split_part(trim( signup_datetime  ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 	then to_timestamp(replace(replace(replace(split_part(trim( signup_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
		else null
	end as timestamp,
	e.timestamp_event,
	e.event_type
from public.cohort_users_raw u
inner join (
	select 
		user_id,
		event_type,
		-- Преоброзование формата даты события
		case 
	 		when replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 		then to_timestamp(replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
			else null
		end as timestamp_event
	from public.cohort_events_raw  ) e
on u.user_id = e.user_id 
)
--Расчет когорт и стажа (month_offset)
select 
	promo_signup_flag,
	date_trunc('month', timestamp):: date as cohort_month,
	date_trunc('month', timestamp_event):: date,
	(extract(year from age(timestamp_event, timestamp)) * 12 + 
	extract(month from age(timestamp_event, timestamp))) as month_offset,
	user_id
from cohort_date
where 
	timestamp is not null
	and timestamp_event is not null
	and coalesce(length(trim(event_type)), 0 ) != 0 
	and event_type != 'test_event' 
	-- Ограничение периода наблюдения (Январь - Июнь 2025)
	and date_trunc('month', timestamp_event):: date between '2025-01-01' and '2025-06-01'
group by timestamp, timestamp_event, promo_signup_flag, user_id
)
--Финальная агрегация для когортного отчета
select 
	promo_signup_flag,
	cohort_month,
	month_offset,
	count(distinct user_id) as users_total
from end_date 
group by promo_signup_flag, cohort_month, month_offset
order by promo_signup_flag, cohort_month, month_offset" (promo_signup_flag,cohort_month,month_offset,users_total) VALUES
	 (0,'2025-01-01',0,70),
	 (0,'2025-01-01',1,58),
	 (0,'2025-01-01',2,53),
	 (0,'2025-01-01',3,55),
	 (0,'2025-01-01',4,41),
	 (0,'2025-01-01',5,20),
	 (0,'2025-02-01',0,63),
	 (0,'2025-02-01',1,52),
	 (0,'2025-02-01',2,48),
	 (0,'2025-02-01',3,45);
INSERT INTO "with end_date as (with cohort_date as (
-- Очистка и приведение типов данных
select 
	u.promo_signup_flag ,
	u.user_id,
	u.signup_source,
	-- Преоброзование формата даты регистрации
	case 
	 	when replace(replace(replace(split_part(trim( signup_datetime  ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 	then to_timestamp(replace(replace(replace(split_part(trim( signup_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
		else null
	end as timestamp,
	e.timestamp_event,
	e.event_type
from public.cohort_users_raw u
inner join (
	select 
		user_id,
		event_type,
		-- Преоброзование формата даты события
		case 
	 		when replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 		then to_timestamp(replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
			else null
		end as timestamp_event
	from public.cohort_events_raw  ) e
on u.user_id = e.user_id 
)
--Расчет когорт и стажа (month_offset)
select 
	promo_signup_flag,
	date_trunc('month', timestamp):: date as cohort_month,
	date_trunc('month', timestamp_event):: date,
	(extract(year from age(timestamp_event, timestamp)) * 12 + 
	extract(month from age(timestamp_event, timestamp))) as month_offset,
	user_id
from cohort_date
where 
	timestamp is not null
	and timestamp_event is not null
	and coalesce(length(trim(event_type)), 0 ) != 0 
	and event_type != 'test_event' 
	-- Ограничение периода наблюдения (Январь - Июнь 2025)
	and date_trunc('month', timestamp_event):: date between '2025-01-01' and '2025-06-01'
group by timestamp, timestamp_event, promo_signup_flag, user_id
)
--Финальная агрегация для когортного отчета
select 
	promo_signup_flag,
	cohort_month,
	month_offset,
	count(distinct user_id) as users_total
from end_date 
group by promo_signup_flag, cohort_month, month_offset
order by promo_signup_flag, cohort_month, month_offset" (promo_signup_flag,cohort_month,month_offset,users_total) VALUES
	 (0,'2025-02-01',4,26),
	 (0,'2025-03-01',0,51),
	 (0,'2025-03-01',1,44),
	 (0,'2025-03-01',2,47),
	 (0,'2025-03-01',3,24),
	 (0,'2025-04-01',0,61),
	 (0,'2025-04-01',1,49),
	 (0,'2025-04-01',2,34),
	 (0,'2025-05-01',0,63),
	 (0,'2025-05-01',1,39);
INSERT INTO "with end_date as (with cohort_date as (
-- Очистка и приведение типов данных
select 
	u.promo_signup_flag ,
	u.user_id,
	u.signup_source,
	-- Преоброзование формата даты регистрации
	case 
	 	when replace(replace(replace(split_part(trim( signup_datetime  ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 	then to_timestamp(replace(replace(replace(split_part(trim( signup_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
		else null
	end as timestamp,
	e.timestamp_event,
	e.event_type
from public.cohort_users_raw u
inner join (
	select 
		user_id,
		event_type,
		-- Преоброзование формата даты события
		case 
	 		when replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 		then to_timestamp(replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
			else null
		end as timestamp_event
	from public.cohort_events_raw  ) e
on u.user_id = e.user_id 
)
--Расчет когорт и стажа (month_offset)
select 
	promo_signup_flag,
	date_trunc('month', timestamp):: date as cohort_month,
	date_trunc('month', timestamp_event):: date,
	(extract(year from age(timestamp_event, timestamp)) * 12 + 
	extract(month from age(timestamp_event, timestamp))) as month_offset,
	user_id
from cohort_date
where 
	timestamp is not null
	and timestamp_event is not null
	and coalesce(length(trim(event_type)), 0 ) != 0 
	and event_type != 'test_event' 
	-- Ограничение периода наблюдения (Январь - Июнь 2025)
	and date_trunc('month', timestamp_event):: date between '2025-01-01' and '2025-06-01'
group by timestamp, timestamp_event, promo_signup_flag, user_id
)
--Финальная агрегация для когортного отчета
select 
	promo_signup_flag,
	cohort_month,
	month_offset,
	count(distinct user_id) as users_total
from end_date 
group by promo_signup_flag, cohort_month, month_offset
order by promo_signup_flag, cohort_month, month_offset" (promo_signup_flag,cohort_month,month_offset,users_total) VALUES
	 (0,'2025-06-01',0,50),
	 (1,'2025-01-01',0,34),
	 (1,'2025-01-01',1,19),
	 (1,'2025-01-01',2,8),
	 (1,'2025-01-01',3,6),
	 (1,'2025-01-01',4,3),
	 (1,'2025-01-01',5,1),
	 (1,'2025-02-01',0,41),
	 (1,'2025-02-01',1,23),
	 (1,'2025-02-01',2,12);
INSERT INTO "with end_date as (with cohort_date as (
-- Очистка и приведение типов данных
select 
	u.promo_signup_flag ,
	u.user_id,
	u.signup_source,
	-- Преоброзование формата даты регистрации
	case 
	 	when replace(replace(replace(split_part(trim( signup_datetime  ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 	then to_timestamp(replace(replace(replace(split_part(trim( signup_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
		else null
	end as timestamp,
	e.timestamp_event,
	e.event_type
from public.cohort_users_raw u
inner join (
	select 
		user_id,
		event_type,
		-- Преоброзование формата даты события
		case 
	 		when replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 		then to_timestamp(replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
			else null
		end as timestamp_event
	from public.cohort_events_raw  ) e
on u.user_id = e.user_id 
)
--Расчет когорт и стажа (month_offset)
select 
	promo_signup_flag,
	date_trunc('month', timestamp):: date as cohort_month,
	date_trunc('month', timestamp_event):: date,
	(extract(year from age(timestamp_event, timestamp)) * 12 + 
	extract(month from age(timestamp_event, timestamp))) as month_offset,
	user_id
from cohort_date
where 
	timestamp is not null
	and timestamp_event is not null
	and coalesce(length(trim(event_type)), 0 ) != 0 
	and event_type != 'test_event' 
	-- Ограничение периода наблюдения (Январь - Июнь 2025)
	and date_trunc('month', timestamp_event):: date between '2025-01-01' and '2025-06-01'
group by timestamp, timestamp_event, promo_signup_flag, user_id
)
--Финальная агрегация для когортного отчета
select 
	promo_signup_flag,
	cohort_month,
	month_offset,
	count(distinct user_id) as users_total
from end_date 
group by promo_signup_flag, cohort_month, month_offset
order by promo_signup_flag, cohort_month, month_offset" (promo_signup_flag,cohort_month,month_offset,users_total) VALUES
	 (1,'2025-02-01',3,10),
	 (1,'2025-02-01',4,2),
	 (1,'2025-03-01',0,31),
	 (1,'2025-03-01',1,19),
	 (1,'2025-03-01',2,8),
	 (1,'2025-03-01',3,8),
	 (1,'2025-04-01',0,44),
	 (1,'2025-04-01',1,20),
	 (1,'2025-04-01',2,6),
	 (1,'2025-05-01',0,45);
INSERT INTO "with end_date as (with cohort_date as (
-- Очистка и приведение типов данных
select 
	u.promo_signup_flag ,
	u.user_id,
	u.signup_source,
	-- Преоброзование формата даты регистрации
	case 
	 	when replace(replace(replace(split_part(trim( signup_datetime  ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 	then to_timestamp(replace(replace(replace(split_part(trim( signup_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
		else null
	end as timestamp,
	e.timestamp_event,
	e.event_type
from public.cohort_users_raw u
inner join (
	select 
		user_id,
		event_type,
		-- Преоброзование формата даты события
		case 
	 		when replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025') ~ '^\d{1,2}/\d{1,2}/\d{4}$'
	 		then to_timestamp(replace(replace(replace(split_part(trim( event_datetime ), ' ', 1), '.', '/') , '-', '/'), '/25' , '/2025'), 'DD/MM/YYYY')
			else null
		end as timestamp_event
	from public.cohort_events_raw  ) e
on u.user_id = e.user_id 
)
--Расчет когорт и стажа (month_offset)
select 
	promo_signup_flag,
	date_trunc('month', timestamp):: date as cohort_month,
	date_trunc('month', timestamp_event):: date,
	(extract(year from age(timestamp_event, timestamp)) * 12 + 
	extract(month from age(timestamp_event, timestamp))) as month_offset,
	user_id
from cohort_date
where 
	timestamp is not null
	and timestamp_event is not null
	and coalesce(length(trim(event_type)), 0 ) != 0 
	and event_type != 'test_event' 
	-- Ограничение периода наблюдения (Январь - Июнь 2025)
	and date_trunc('month', timestamp_event):: date between '2025-01-01' and '2025-06-01'
group by timestamp, timestamp_event, promo_signup_flag, user_id
)
--Финальная агрегация для когортного отчета
select 
	promo_signup_flag,
	cohort_month,
	month_offset,
	count(distinct user_id) as users_total
from end_date 
group by promo_signup_flag, cohort_month, month_offset
order by promo_signup_flag, cohort_month, month_offset" (promo_signup_flag,cohort_month,month_offset,users_total) VALUES
	 (1,'2025-05-01',1,10),
	 (1,'2025-06-01',0,47);
