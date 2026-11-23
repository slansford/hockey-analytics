with bronze_team_standings as (
    select
        game_date,
        player_id,
        name__default,
        team_abbrev,
        position_group,
        goals,
        assists,
        points
    from {{ source('bronze', 'nhle_player_game_stats') }} 
)

select
    *
from bronze_team_standings