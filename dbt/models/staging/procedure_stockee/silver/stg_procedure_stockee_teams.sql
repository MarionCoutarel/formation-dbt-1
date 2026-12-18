-- Permet de trouver l'équipe d'un utilisateur
-- Si plusieurs équipes alors on met Multi pour éviter les doublons

select
    id,
    teams,
    case
        when jsonb_array_length(teams) = 1 then teams -> 0 ->> 'name' else 'Multi'
						    end as Teams_Name,
	case
		when jsonb_array_length(teams) = 1 then teams -> 0 ->> 'id' else '999'
						    end as Teams_Code
from {{ ref('raw_owners')}}
where jsonb_typeof(teams) = 'array'