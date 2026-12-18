

WITH owners_snp AS (

    SELECT
       id

    FROM {{ ref('hubspot_snapshot') }}

    WHERE dbt_is_deleted = 'true'

)

SELECT
     SOURCE,
     Dt_Insert_ODS,

    case when owners_snp is not null then 1 else 0 end as Flag_Delete,
    owner_code,
    owner_name,
    owner_teams,
    owner_teams_code
from {{ ref('stg_dim_owner_in')}} as o
left join owners_snp
on owners_snp.id = o.owner_code
