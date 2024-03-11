from pydantic import BaseModel
from typing import List
class User(BaseModel):
    username: str
    password: str
    colour: int

class Colour(BaseModel):
   username: str
   colour: str 

class GameAdd(BaseModel):
    username: str
    game_id: str

class GameChange(BaseModel):
    username: str
    game_id: str
    score: int
    kills: int
    deaths: int

class UserName(BaseModel):
    username: str

class FilterChange(BaseModel):
    username: str
    taps: List[float]