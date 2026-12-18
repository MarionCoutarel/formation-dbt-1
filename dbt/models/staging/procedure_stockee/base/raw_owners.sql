select
id,
teams,
updated_at,
first_name,
last_name

from {{source('hubspot','owners')}}
