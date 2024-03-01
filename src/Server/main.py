from fastapi import FastAPI
app = FastAPI()

@app.post("/add_user")
async def authenticate_user():
    pass