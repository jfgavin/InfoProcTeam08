import sqlite3
import time

class DB:
    def __init__(self, db_conn_str):
        self.db = sqlite3.connect(db_conn_str)
        self.cur = self.db.cursor()
    
    # def check_user_exists(self, username, password):
    #     query = f"SELECT * FROM Users WHERE username = '{username}'"
    #     res = self.cur.execute(query).fetchall()
    #     if len(res) > 0:
    #         return True
    #     else:
    #         return False
    def auth(self, username, hp, colour):
        query = f"SELECT * FROM Users WHERE username = '{username}'"
        res = self.cur.execute(query).fetchall()
        print("here")
        if len(res) > 0:
            dbhp = self.get_usr_password(username)
            print(hp)
            print(dbhp)
            if dbhp == hp:
                print("here")
                return True
            else:
                return False
        print("here")
        query = f"INSERT INTO Users VALUES ('{username}', '{hp}', '{colour}')"
        self.cur.execute(query)
        # add the default coefficent values
        for i in range(3):
            self.add_tap(username, i, 0.5)
        return True
    
    def get_colour(self, username):
        query = f"SELECT colour FROM Users WHERE username = '{username}'"
        res = self.cur.execute(query).fetchall()
        return res[0][0]

    def add_tap(self, username, tap_no, tap_val):
        query = f"INSERT INTO Filters VALUES ('{username}', {tap_no}, {tap_val})"
        self.cur.execute(query)
        self.db.commit()

    def get_usr_password(self, username):
        query = f"SELECT hash_password FROM Users WHERE username = '{username}'"
        print("here2")
        res = self.cur.execute(query)
        print("here1")
        return res.fetchall()[0][0]

    def change_colour(self, username, colour):
        query = f"UPDATE Users SET colour = '{colour}' WHERE username = '{username}'"
        self.cur.execute(query)
        self.db.commit()
        
    def get_user_stats(self, username):
        query = f"SELECT MAX(score), SUM(kills), SUM(deaths) FROM Games WHERE username = '{username}'"
        res = self.cur.execute(query)
        return [item for item in res.fetchall()[0]]
    
    def create_match(self, username):
        game_id = str(int(time.time()))
        query = f"INSERT INTO Games VALUES ('{game_id}', '{username}', 0, 0, 0)"
        self.cur.execute(query)
        self.db.commit()
        return game_id
    
    def add_player_to_match(self, game_id, username):
        query = f"INSERT INTO Games VALUES ('{game_id}', '{username}', 0, 0, 0)"
        self.cur.execute(query)
        self.db.commit()
        return game_id
    
    def change_game_data(self, game_id, username, score, kills, deaths):
        query = f"SELECT * FROM Games WHERE game_id = '{game_id}' AND username = '{username}'"
        res = self.cur.execute(query).fetchall()
        if len(res) < 1:
            query = f"INSERT INTO Games VALUES ('{game_id}', '{username}', {score}, {kills}, {deaths})"
            self.cur.execute(query)
            self.db.commit()
        else:
            query = f"UPDATE Games SET score = {score}, kills = {kills}, deaths = {deaths} WHERE game_id = '{game_id}' AND username = '{username}'"
            self.cur.execute(query)
            self.db.commit()
        return game_id
    
    def change_filter_vals(self, username, taps):
        # delete all the taps in the database
        query = f"DELETE FROM Filters WHERE username = '{username}'"
        self.cur.execute(query)
        self.db.commit()

        # add the new taps
        for i in range(len(taps)):
            self.add_tap(username, i, taps[i])
    
    def get_taps(self, username):
        query = f"SELECT tap_no, tap_value FROM Filters WHERE username = '{username}'"
        data = self.cur.execute(query).fetchall()
        return [val for i, val in data]
    
    def get_game_scores(self, game_id):
        query = f"SELECT score FROM Games WHERE game_id = '{game_id}'"
        data = self.cur.execute(query).fetchall()
        return [data[0][0], data[1][0]]
    
def init():
    return DB("marble_db.db")   

if __name__ == "__main__":
    test = DB("marble_db.db")
    print(test.get_user_stats("Jay"))
