import sqlite3

class DB:
    def __init__(self, db_conn_str):
        self.db = sqlite3.connect(db_conn_str)
        self.cur = self.db.cursor()
    
    def add_user(self, username, hp, mt):
        query = f"SELECT * FROM Users WHERE username = '{username}'"
        res = self.cur.execute(query).fetchall()
        print(res)
        if len(res) > 0:
            raise Exception(1)
        query = f"INSERT INTO Users VALUES ('{username}', '{hp}', 0, 0, 0, '{mt}')"
        self.cur.execute(query)
        self.db.commit()
        
    def add_marble_type(self, marble_type, speed, power, size, boost_recharge_time):
        query = f"INSERT INTO Marbles VALUES ('{marble_type}', {speed}, {power}, {size}, {boost_recharge_time})"
        self.cur.execute(query)
        self.db.commit()
        
    def get_user_data(self, username):
        query = f"SELECT high_score, kills, deaths FROM Users WHERE username = '{username}'"
        res = self.cur.execute(query)
        return res.fetchall()
        
    def get_usr_password(self, username):
        query = f"SELECT hash_password FROM Users WHERE username = '{username}'"
        res = self.cur.execute(query)
        return res.fetchall()
    
    def change_user_scores(self, username, highscore, kills, deaths):
        # get current data
        res = self.get_user_data(username)
        if len(res) > 0 and len(res[0]) > 2:
            hsw = max(highscore, res[0][0])
            kills += res[0][1]
            deaths += res[0][2]
            query = f"UPDATE Users SET high_score = {hsw}, kills = {kills}, deaths = {deaths} WHERE username = '{username}'"
            # print(query)
            self.cur.execute(query)
            self.db.commit()
        else:
            raise Exception("failed to change scores")
        
    def get_all_marbles(self):
        return self.db.execute("SELECT * FROM Marbles").fetchall()

    def chng_marble_type(self, username, marble_type):
        # check marble exists
        query = f"SELECT COUNT(*) FROM Marbles WHERE marble_type = '{marble_type}'"
        exists = self.cur.execute(query).fetchall()[0][0]

        if exists == 1:
            query = f"UPDATE Users SET marble_type = '{marble_type}' WHERE username = '{username}'"
            self.cur.execute(query)
            self.db.commit()
        else:
            raise Exception("invalid marble type")
        

def init():
    return DB("marble_db.db")

if __name__ == "__main__":
    test = init()
    test.chng_marble_type("jay", "test2")
    # print(test.get_all_marbles())
    # test.add_marble_type("test1", 6, 11, 10, 10)
    # test.change_user_scores("jay", 100, 2, 3)

    # db = sqlite3.connect("marble_db.db")
    # print(test.get_usr_password("j"))
    # db.commit()
    pass  
