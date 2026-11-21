-- created_at: 2026-11-20T00:25:45.375539379+00:00
-- finished_at: 2026-11-20T00:25:45.377880957+00:00
-- elapsed: 2ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "hockey_analytics", "target_name": "dev"} */

    
    select schema_name
    from system.information_schema.schemata
    
    where lower(catalog_name) = '"nhle"'
    
  
  ;

-- created_at: 2026-11-20T00:25:45.378481177+00:00
-- finished_at: 2026-11-20T00:25:45.379421579+00:00
-- elapsed: 940us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "hockey_analytics", "target_name": "dev"} */

    
        select type from duckdb_databases()
        where lower(database_name)='nhle'
        and type='sqlite'
    
  ;

-- created_at: 2026-11-20T00:25:45.379733151+00:00
-- finished_at: 2026-11-20T00:25:45.380645323+00:00
-- elapsed: 912us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "hockey_analytics", "target_name": "dev"} */

    
    
        create schema if not exists "nhle"."silver"
    ;

-- created_at: 2026-11-20T00:25:45.397797633+00:00
-- finished_at: 2026-11-20T00:25:45.401868538+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.hockey_analytics.team_standings
-- query_id: not available
-- desc: get_relation > list_relations call
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'silver' AND lower(table_catalog) = lower('nhle');

-- created_at: 2026-11-20T00:25:45.404705468+00:00
-- finished_at: 2026-11-20T00:25:45.410932845+00:00
-- elapsed: 6ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.hockey_analytics.team_standings
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.hockey_analytics.team_standings", "profile_name": "hockey_analytics", "target_name": "dev"} */

  
  create view "nhle"."silver"."team_standings__dbt_tmp" as (
    with bronze_team_standings as (
    select
        conference_abbrev,
        conference_home_sequence,
        conference_l10_sequence,
        conference_name,
        conference_road_sequence,
        conference_sequence,
        date,
        division_abbrev,
        division_home_sequence,
        division_l10_sequence,
        division_name,
        division_road_sequence,
        division_sequence,
        game_type_id,
        games_played,
        goal_differential,
        goal_differential_pctg,
        goal_against,
        goal_for,
        goals_for_pctg,
        home_games_played,
        home_goal_differential,
        home_goals_against,
        home_goals_for,
        home_losses,
        home_ot_losses,
        home_points,
        home_regulation_plus_ot_wins,
        home_regulation_wins,
        home_ties,
        home_wins,
        l10_games_played,
        l10_goal_differential,
        l10_goals_against,
        l10_goals_for,
        l10_losses,
        l10_ot_losses,
        l10_points,
        l10_regulation_plus_ot_wins,
        l10_regulation_wins,
        l10_ties,
        l10_wins,
        league_home_sequence,
        league_l10_sequence,
        league_road_sequence,
        league_sequence,
        losses,
        ot_losses,
        point_pctg,
        points,
        regulation_plus_ot_win_pctg,
        regulation_plus_ot_wins,
        regulation_win_pctg,
        regulation_wins,
        road_games_played,
        road_goal_differential,
        road_goals_against,
        road_goals_for,
        road_losses,
        road_ot_losses,
        road_points,
        road_regulation_plus_ot_wins,
        road_regulation_wins,
        road_ties,
        road_wins,
        season_id,
        shootout_losses,
        shootout_wins,
        streak_code,
        streak_count,
        team_logo,
        team_logo_dark,
        "ties",
        waivers_sequence,
        wildcard_sequence,
        win_pctg,
        wins,
        team_abbrev__default,
        team_common_name__default,
        team_name__default,
        team_name__fr,
        place_name__default,
        place_name__fr,
        team_common_name__fr
    from "nhle"."bronze"."nhle_team_standings" 
)

select
    *
from bronze_team_standings
  );
;

-- created_at: 2026-11-20T00:25:45.413110158+00:00
-- finished_at: 2026-11-20T00:25:45.420531534+00:00
-- elapsed: 7ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.hockey_analytics.team_standings
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.hockey_analytics.team_standings", "profile_name": "hockey_analytics", "target_name": "dev"} */
alter view "nhle"."silver"."team_standings" rename to "team_standings__dbt_backup";

-- created_at: 2026-11-20T00:25:45.422069882+00:00
-- finished_at: 2026-11-20T00:25:45.425789806+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.hockey_analytics.team_standings
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.hockey_analytics.team_standings", "profile_name": "hockey_analytics", "target_name": "dev"} */
alter view "nhle"."silver"."team_standings__dbt_tmp" rename to "team_standings";

-- created_at: 2026-11-20T00:25:45.428070945+00:00
-- finished_at: 2026-11-20T00:25:45.431144610+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.hockey_analytics.team_standings
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.hockey_analytics.team_standings", "profile_name": "hockey_analytics", "target_name": "dev"} */

      drop view if exists "nhle"."silver"."team_standings__dbt_backup" cascade
    ;

-- created_at: 2026-11-20T00:25:45.439481757+00:00
-- finished_at: 2026-11-20T00:25:45.443526137+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.hockey_analytics.not_null_team_standings_date.dfde82a4ab
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.hockey_analytics.not_null_team_standings_date.dfde82a4ab", "profile_name": "hockey_analytics", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select date
from "nhle"."silver"."team_standings"
where date is null



  
  
      
    ) dbt_internal_test;

