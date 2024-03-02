from pydantic import BaseModel

class User(BaseModel):
    username: str
    hash_password: str

class ScoreChange(BaseModel):
    username: str
    highscore: int
    kills: int
    deaths: int

class MarbleChange(BaseModel):
    username: str
    marble_type: str