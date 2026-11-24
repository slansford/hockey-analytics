import dlt
from dlt.sources.helpers.rest_client.client import RESTClient
from datetime import date, timedelta

client = RESTClient(base_url="https://api-web.nhle.com/v1/")

def date_range(start: date, end: date):
    d = start
    while d <= end:
        yield d
        d += timedelta(days=1)

@dlt.source
def nhle_source(start_date: date, end_date: date):

    @dlt.resource(
            name="team_standings",
            table_name="nhle_team_standings",
            write_disposition="merge",
            primary_key=["date", "team_abbrev__default"]
    )       
    def team_standings():

        for date in date_range(start_date, end_date):
            standings = client.get(f"standings/{date.isoformat()}").json().get("standings", [])
            for row in standings:
                yield row

    @dlt.resource(
            name="games",
            table_name="nhle_games",
            write_disposition="merge",
            primary_key="id",
            max_table_nesting=0
    )
    def games():
        for date in date_range(start_date, end_date):
            for game in client.get(f"score/{date.isoformat()}").json().get("games", []):
                game["game_date"] = date.isoformat()
                yield game

    @dlt.transformer(
        data_from=games,
        table_name="nhle_player_game_stats",
        write_disposition="merge",
        primary_key=["game_id", "player_id"]
    )
    def player_game_stats(game):
        if game.get("gameState") not in ('OFF', 'FINAL'):
            return
        boxscore = client.get(f"gamecenter/{game['id']}/boxscore").json()
        for team in ("awayTeam", "homeTeam"):
            groups = boxscore.get("playerByGameStats").get(team)
            for group in ("forwards", "defense", "goalies"):
                for player in groups.get(group, []):
                    yield {
                        **player,
                        "game_id": game.get("id"),
                        "game_date": game.get("game_date"),
                        "team_abbrev": boxscore.get(team).get("abbrev"),
                        "position_group": group
                    }

    return team_standings#, games, player_game_stats

def load_nhle(start_date: date, end_date: date) -> None:
    pipeline = dlt.pipeline(
        pipeline_name="nhle",
        destination=dlt.destinations.duckdb("nhle.duckdb"),
        dataset_name="bronze",
    )

    load_info = pipeline.run(nhle_source(start_date, end_date))
    print(load_info)

def load_nhle_file(start_date: date, end_date: date) -> None:
    pipeline = dlt.pipeline(
        pipeline_name="nhle_file",
        destination="filesystem",
        dataset_name="bronze"
    )
    load_info = pipeline.run(nhle_source(start_date, end_date), loader_file_format="jsonl")
    print(load_info)

if __name__ == "__main__":
    yesterday = date.today() - timedelta(days=1)
    load_nhle_file(yesterday, yesterday)