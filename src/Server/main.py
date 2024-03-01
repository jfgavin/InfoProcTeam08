from fastapi import FastAPI
app = FastAPI()

@app.post("/add_user")
async def add_user():
    pass

@app.post("/auth")
async def auth_user():
    pass