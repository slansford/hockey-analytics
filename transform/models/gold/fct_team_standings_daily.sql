with silver as (
    select
        date,
        conference_name,
        division_name,
        team_common_name__default,
        games_played,
        wins,
        losses,
        ot_losses,
        points,
        point_pctg
    from {{ ref('team_standings') }}
)

select
    date,
    conference_name,
    division_name,
    team_common_name__default as team_name,
    games_played,
    wins,
    losses,
    ot_losses,
    points,
    point_pctg
from silver

order by date, conference_name, division_name, team_name desc