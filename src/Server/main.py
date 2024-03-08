from fastapi import FastAPI, Request, Response, WebSocket
from Models.User import User, ScoreChange, MarbleChange
from DB.sqlite_db import init
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()

db = init()

# url:8080/add_user
# create user
@app.get("/add_user")
async def add_user(req: User):
    print("here")
    try:
        db.add_uscher(req.username, req.hash_password, "test")
        return {"created": True, "message": "success"}
    except Exception as e:
        return {"created": False, "message": "username is taken" if len(e.args) > 0 and e.args[0] == 1 else "an error occured"}

# authenticate user
@app.post("/auth")
async def auth_user(req: User):
    try:
        res = db.get_usr_password(req.username)
        if len(res) > 0 and res[0][0] == req.hash_password:
            return {"auth": True}
        else:
            raise Exception(1)
    except Exception as e:
        return {"auth": False, "message": "wrong password" if len(e.args) > 0 and e.args[0] == 1 else "server error"}
    
# changing password?

# get highscore data
# use auth tokens?
@app.get("/get_user_data")
async def get_user_data(req: Request):
    try:
        req_data = dict(await req.json())
        if "username" in req_data:
            res = db.get_user_data(req_data["username"])
            if len(res) > 0 and len(res[0]) > 2:
                return {
                    "status": "success",
                    "high_score": res[0][0],
                    "kills": res[0][1],
                    "deaths": res[0][2]
                }
            else:
                raise Exception("user does not exist")
        else:
            raise Exception("incorrect/no data sent")
    except Exception as e:
        return {"status": "failed"}

# update score data
@app.patch("/update_user_data")
async def update_user_data(req: ScoreChange):
    try:
        db.change_user_scores(req.username, req.highscore, req.kills, req.deaths)
        return {"status": "success"}
    except Exception as e:
        return {"status": "failed"}

# getting all marble types
@app.get("/get_marble_types")
async def get_marble_types():
    try:
        res = db.get_all_marbles()
        marbles = []
        for marble in res:
            marbles.append({
                "marble_type": marble[0],
                "speed": marble[1],
                "power": marble[2],
                "size": marble[3],
                "boost_recharge": marble[4]
            })
        return {"status": "success", "items": marbles}
    except Exception as e:
        return {"status": "failed"}
    
# changing user marble type 
@app.patch("/chng_marble_type")
async def chng_marble_type(req: MarbleChange):
    try:
        db.chng_marble_type(req.username, req.marble_type)
        return {"status": "success"}
    except Exception:
        return {"status": "failed"}

conns = {}

@app.websocket("/game/{username}")
async def sync_game_data(username: str, websocket: WebSocket):
    await websocket.accept()
    conns[username] = websocket

    try:
        while True:
            res = await websocket.receive_json()
            for user, user_ws in list(conns.items()):
                if user != username:
                    await user_ws.send_json({
                       "username": username,
                       "position": res["message"]
                   })
    except:
        del conns[username]
        websocket.close()

def custom_headers():
    headers = {"Cross-Origin-Opener-Policy": "same-origin", "Cross-Origin-Embedder-Policy": "require-corp"}
    return headers

@app.get("/")
async def get_root():
    headers = custom_headers()
    return FileResponse("Game/Webgame1.html", headers=headers)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/{file_path:path}")
async def static_game_assets(file_path: str):
    # res = 
    # res.headers = custom_headers()
    return FileResponse(f"Game/{file_path}", headers=custom_headers())

# app.mount("/", StaticFiles(directory="Game"), name="Game")

if __name__ == "__main__":
    import uvicorn

    # 18.171.135.226
    # https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/
    # https
    # generate keys: openssl req -x509 -newkey rsa:4096 -nodes -out cert.pem -keyout key.pem -days 365
    uvicorn.run("main:app", ssl_keyfile="Credentials/key.pem", ssl_certfile="Credentials/cert.pem", port=8080, host='0.0.0.0', reload=True)
    
    # http
    # uvicorn.run("main:app", port=8080, host='0.0.0.0', reload=True)


    # works with:
    # npm install local-web-server
    # npx local-web-server --https --cors.embedder-policy "require-corp" --cors.opener-policy "same-origin" --directory "."