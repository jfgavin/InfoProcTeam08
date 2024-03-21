from fastapi import FastAPI, Request, Response, WebSocket
from Models.User import User, GameChange, UserName, FilterChange, GameAdd, Colour
from DB.sqlite_db import init
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
from fastapi.middleware.cors import CORSMiddleware

FAIL_MESS = {"status": "failed"}
SUCC_MESS = {"status": "success"}

app = FastAPI()
db = init()

# user endpoints
# @app.get("/add_user")
# async def add_user(req: User):
#     print("here")
#     try:
#         db.add_uscher(req.username, req.hash_password, "test")
#         return {**SUCC_MESS}
#     except Exception as e:
#         return FAIL_MESS

@app.post("/auth")
async def auth_user(req: User):
    colour = "ffffffff"
    try:
        res = db.auth(req.username, req.password, colour)
        if res == True:
            colour = db.get_colour(req.username)
        return {**SUCC_MESS, "auth": res, "colour": colour}
    except Exception as e:
        return {**FAIL_MESS, "auth": False, "colour": colour}
    
@app.get("/test")
def test():
    return "test"

@app.get("/get_user_stats")
async def get_user_data(req: UserName):
    try:
        data = db.get_user_stats(req.username)
        return {
            **SUCC_MESS,
            "score": data[0],
            "kills": data[1],
            "deaths": data[2]
        }
    except:
        return {
            **FAIL_MESS,
            "score": data[0],
            "kills": data[1],
            "deaths": data[2]
        }
    
@app.get("/colour/get")
async def get_colour(req: UserName):
    try:
        colour = db.get_colour(req.username)
        return {
            **SUCC_MESS,
            "colour": colour
        }
    except:
        return {
            **FAIL_MESS,
            "colour": "ffffffff"
        }
    
@app.patch("/colour/update")
async def change_colour(req: Colour):
    try:
        db.change_colour(req.username, req.colour)
        return SUCC_MESS
    except:
        return FAIL_MESS

# game endpoints

@app.post("/game/create")
async def create_game(req: UserName):
    try:
        res = db.create_match(req.username)
        return {**SUCC_MESS, "game_id": res}
    except:
        return {**FAIL_MESS, "game_id": ""}

@app.post("/game/add")
async def add_to_game(req: GameAdd):
    try:
        db.add_player_to_match(req.game_id, req.username)
        return SUCC_MESS
    except Exception as e:
        print(e)
        return FAIL_MESS

@app.patch("/game/update")
async def update_game_data(req: GameChange):
    try:
        db.change_game_data(req.game_id, req.username, req.score, req.kills, req.deaths)
        return SUCC_MESS
    except Exception as e:
        print(e)
        return FAIL_MESS

@app.get("/game/all_scores/{game_id}")
async def get_all_scores(game_id: str):
    # print(game_id)
    try:
        data = db.get_game_scores(game_id)
        return {
            **SUCC_MESS,
            "score1": data[0],
            "score2": data[1]
        }
    except Exception as e:
        print(e)
        return {**FAIL_MESS, "score1": 0, "score2": 0}

# filter endpoints
@app.get("/filter/get")
async def get_filter_values(req: UserName):
    try:
        data = db.get_taps(req.username)
        if len(data) == 0:
            raise Exception(1)
        return {
            **SUCC_MESS,
            "taps": data
        }
    except:
        return {**FAIL_MESS, "taps": []}

@app.post("/filter/modify")
async def modify_filter_vals(req: FilterChange):
    try:
        db.change_filter_vals(req.username, req.taps)
        return SUCC_MESS
    except:
        return FAIL_MESS



# conns = {}

# @app.websocket("/game/{username}")
# async def sync_game_data(username: str, websocket: WebSocket):
#     await websocket.accept()
#     conns[username] = websocket

#     try:
#         while True:
#             res = await websocket.receive_json()
#             for user, user_ws in list(conns.items()):
#                 if user != username:
#                     await user_ws.send_json({
#                        "username": username,
#                        "position": res["message"]
#                    })
#     except:
#         del conns[username]
#         websocket.close()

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

    # nohup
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