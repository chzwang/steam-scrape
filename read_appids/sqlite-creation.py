import requests
import json
import sqlite3
from contextlib import closing
import os

os.makedirs("databases", exist_ok=True)

#game_ids_url = 'https://raw.githubusercontent.com/jsnli/steamappidlist/refs/heads/master/data/games_appid.json'
#Read IDs from the creation of appids

def read_game_json(url=game_ids_url):
    response = requests.get(url)
    response.raise_for_status()
    data = response.json()

    return data

def create_sqlite(data):
    appids = [item['appid'] for item in data]
    
    with closing(sqlite3.connect("databases/steam_api.db")) as conn:
        with conn:
            conn.execute("""
            CREATE TABLE IF NOT EXISTS apps (
                appid  INTEGER PRIMARY KEY,
                status TEXT NOT NULL DEFAULT 'pending'
            )""")

            conn.executemany(
            "INSERT OR IGNORE INTO apps (appid) VALUES (?)",
            [(appid,) for appid in appids])





def main():
    app_ids = read_game_json()
    create_sqlite(app_ids)


if __name__ == "__main__":
    main()