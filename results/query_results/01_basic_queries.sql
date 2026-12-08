-- Негізгі сұраныстар

-- 1.2: Клиенттер орналасқан қалалардың бірегей ID-лерін шығару
select distinct city_id
FROM customers;

-- 1.7: Ең жоғары жалақы алатын 3 қызметкердің аты-жөнін және жалақысын шығару
select first_name, last_name, salary
from employees
order by salary desc
limit 3;
