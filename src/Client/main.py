from fastapi import FastAPI

app = FastAPI()

@app.get("/get_accelerometer_data")
async def get_root():
    return "this is a test"