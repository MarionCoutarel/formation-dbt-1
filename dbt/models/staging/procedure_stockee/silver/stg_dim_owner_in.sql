-- Reconstitution de la table owner en gérant les doublons d'équipe

select 
    'hubspot' as SOURCE,
    ro.updated_at as Dt_Insert_ODS,
--    current_date as Dt_Insert_DWH,
    0 as Flag_Delete,
    ro.id as owner_code,
    concat(ro.first_name,' ', ro.last_name) as owner_name,
    coalesce(t.Teams_Name,'') as owner_teams,
    coalesce(t.Teams_Code, '') as owner_teams_code

from {{ ref('raw_owners')}} as ro
left join {{ ref('stg_procedure_stockee_teams')}} as t
on t.id = ro.id