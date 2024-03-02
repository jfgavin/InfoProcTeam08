import sqlite3

def create_sql_stmt(table_name, attrs: dict):
    return f'CREATE TABLE {table_name}({"".join([str(key) + " " + str(vals) + (", " if key != list(attrs.items())[-1][0] else "") for key, vals in list(attrs.items())])})'

def create_tables(db_path):
    db = sqlite3.connect(db_path)
    user_attrs = {
        "username": "TEXT PRIMARY KEY",
        "hash_password": "TEXT",
        "high_score": "INTEGER",
        "kills": "INTEGER",
        "deaths": "INTEGER",
        "marble_type": "TEXT",
        "FOREIGN KEY (marble_type)": "REFERENCES Marbles(marble_type)"
    }

    marble_attrs = {
        "marble_type": "TEXT PRIMARY KEY",
        "speed": "INTEGER",
        "power": "INTEGER",
        "size": "INTEGER",
        "boost_recharge_time": "INTEGER",
    }

    db.execute(create_sql_stmt("Marbles", marble_attrs))
    db.execute(create_sql_stmt("Users", user_attrs))
    # print(create_sql_stmt("Marbles", marble_attrs))
    # print(create_sql_stmt("Users", user_attrs))
    

    

if __name__ == "__main__":
    create_tables("marble_db.db")