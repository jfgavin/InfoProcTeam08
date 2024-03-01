import sqlite3

class DB:
    def __init__(self, db_conn_str):
        self.db = sqlite3.connect(db_conn_str)
    
    def add_user(self, username, hp):
        self.db.execute(f"""
INSERT INTO Users VALUES
({username}, {hp}, 0, 0, 0)
""")
        
if __name__ == "__main__":
    test = DB("marble_db.db")
    test.add_user("test", "vjcfd")