with bronze_team_standings as (
    select
        conference_name,
        date,
        division_name,
        games_played,
        goal_against,
        goal_for,
        losses,
        ot_losses,
        point_pctg,
        points,
        season_id,
        shootout_losses,
        shootout_wins,
        wins,
        team_common_name__default,
    from {{ source('bronze', 'nhle_team_standings') }}
    qualify row_number() over (
        partition by date, team_common_name__default      -- the natural key
        order by cast(_dlt_load_id as float64) desc       -- newest load wins
    ) = 1

)

select
    *
from bronze_team_standings