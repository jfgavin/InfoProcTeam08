import sqlite3


class DB:
    def __init__(self, db_conn_str):
        self.db = sqlite3.connect(db_conn_str)
    
    def add_user(self, username, hp, mt):
        try:
            self.db.execute(f"INSERT INTO Users VALUES ({username}, {hp}, 0, 0, 0, {mt})")
        except:
            raise Exception("failed to create user")
        
    def add_marble_type(self, marble_type, speed, power, size, boost_recharge_time):
        try:
            self.db.execute(f"INSERT INTO Marbles VALUES ({marble_type, speed, power, size, boost_recharge_time})")
        except:
            raise Exception("failed to create marble")
        
    def get_user_data(self, username):
        try:
            self.db.execute(f"SELECT high_score, kills, deaths FROM Users WHERE username = {username}")
        except:
            raise Exception("failed to get user data")
        
if __name__ == "__main__":
    test = DB("marble_db.db")
    test.add_user("test", "vjcfd")