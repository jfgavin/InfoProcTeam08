from fastapi import FastAPI

app = FastAPI()

@app.get("/get_accelerometer_data")
async def get_root():
    return "this is a test"

if __name__ == "__main__":
    import uvicorn

    uvicorn.run("main:app", host="localhost", port=3000, reload=True)