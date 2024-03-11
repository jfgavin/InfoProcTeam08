import sqlite3
from sqlite_db import DB

def create_sql_stmt(table_name, attrs: dict):
    return f'CREATE TABLE {table_name}({"".join([str(key) + " " + str(vals) + (", " if key != list(attrs.items())[-1][0] else "") for key, vals in list(attrs.items())])})'

def create_tables(db_path):
    db = sqlite3.connect(db_path)
    user_attrs = {
        "username": "TEXT PRIMARY KEY",
        "hash_password": "TEXT",
        "colour": "TEXT",
    }

    filter_attrs = {
        "username": "TEXT",
        "tap_no": "INTEGER",
        "tap_value": "REAL",
        "PRIMARY KEY": "(username, tap_no)",
        "FOREIGN KEY (username)": "REFERENCES Users(username)"
    }

    weak_game_attrs = {
        "game_id": "TEXT",
        "username": "TEXT",
        "score": "INTEGER",
        "kills": "INTEGER",
        "deaths": "INTEGER",
        "PRIMARY KEY": "(game_id, username)",
        "FOREIGN KEY (username)": "REFERENCES Users(username)",
        "FOREIGN KEY (game_id)": "REFERENCES Games(game_id)"
    }

    create_queries = [create_sql_stmt("Users", user_attrs), create_sql_stmt("Filters", filter_attrs), create_sql_stmt("Games", weak_game_attrs)]
    for query in create_queries:
        db.execute(query)
    print("created tables")
    

if __name__ == "__main__":
    create_tables("marble_db.db")
    db = DB("marble_db.db")
    file = open("TestData/user.csv")
    data = file.read().split("\n")
    for record in data:
        user_r = record.split(", ")
        db.auth(user_r[0], user_r[1], user_r[2])