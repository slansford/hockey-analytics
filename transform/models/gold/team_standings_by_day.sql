with silver as (
    select
        date,
        conference_name,
        division_name,
        team_name__default,
        games_played,
        wins,
        losses,
        ot_losses,
        points,
        point_pctg

    from {{ ref('team_standings')}}

)

select

date as "date",
conference_name as "conference_name",
division_name as "division_name",
team_name__default as "team_name",
games_played as "games_played",
wins as "wins",
losses as "losses",
ot_losses as "ot_losses",
points as "points",
point_pctg as "point_pctg"

from silver

order by "date", "conference_name", "division_name", "point_pctg" desc