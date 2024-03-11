import asyncio
import json
import requests
import websockets
import random
from time import sleep
import intel_jtag_uart

TLD = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080"

x, y, button, switch = 0, 0, 0, 0
try:
    ju = intel_jtag_uart.intel_jtag_uart()
except Exception as e:
    print(e)
    exit()


async def FPGAdata(websocket):
    previous = "0,0,0,"
    new_end = 0
    while True:
        print("Start of FPGAData")
        ju.write("".encode())
        data = str(ju.read())
        print("data", data)
        start = data.find("(")
        end = data.find(")")
        if start == -1 or end == -1:
            await asyncio.gather(*[websocket.send(previous) for websocket in connected])
            continue
        while end < len(data) and end < start:
            new_end =  data[end+1:].find(")")
            if new_end == -1:
                break
            end += new_end + 1
        if new_end == -1:
            await asyncio.gather(*[websocket.send(previous) for websocket in connected])
            continue
        last = data[start+1:end]
        if last != "":
            print(last)
            previous = last
            await asyncio.gather(*[websocket.send(last) for websocket in connected])
            print("lol")
        else:
            #Check this
            print("goes here")
            await asyncio.gather(*[websocket.send(previous) for websocket in connected])
        #)()
        #()(
        #()
        
        
        # start = data.find("(")
        # end = data.find(")")
        # if start == -1 or end == -1 or :
        #     await asyncio.gather(*[websocket.send(previous) for websocket in connected])
        #     continue
        # )(  )
        # while end < start:
        #     end += data[end + 1 :].find(")") + 1
        # last = data[start+1:end]

        # if last != "":
        #     print(last)
        #     previous = last
        #     await asyncio.gather(*[websocket.send(last) for websocket in connected])
        #     print("lol")
        # else:
        #     #Check this
        #     print("goes here")
        #     await asyncio.gather(*[websocket.send(previous) for websocket in connected])

    # pass


async def parse_command(s, websocket):
    cm = s.split(",")
    if len(cm) < 0:
        raise Exception("not enough arguements")
    elif cm[0] == "auth":
        await auth(cm[1], cm[2], websocket)
    elif cm[0] == "colourset":
        await change_colour(cm[1], cm[2])

async def recv(websocket):
    while True:
        print("mine")
        message = await websocket.recv()
        print(message)
        await parse_command(message, websocket)
        print("craft")
        # score_req(game_id)
        # tappedmf(username)
        # add_user(username, password)
        # auth(username, password)
        # create_game(username)
        # add_user_game(username, game_id)
        # change_score(username, game_id, score, kills, deaths)
        # change_colour(username, colour)
        # change_filter(username, taps)

# def score_req(game_id):
#     url = f"{TLD}/game/all_scores/{game_id}"
#     response = requests.get(url, verify=False)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         data_dict = json.load(data)
#         ju.write(str((data_dict["score1"], data_dict["score2"], 0, 0)).encode())
#         print(json.dumps(data, indent=4))

#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


# def tappedmf(usernamem):
#     url = f"{TLD}/filter/get"
#     jsonbody = {"username": username}
#     response = requests.get(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         data_dict = json.load(data)
#         ju.write(str(("N", "N", data_dict["taps"][0], data_dict["taps"][1])).encode())
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


# def add_user(username, password):
#     url = f"{TLD}/add_user"
#     jsonbody = {"username": username, "password": password}
#     response = requests.get(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


async def auth(username, password, websocket):
    url = f"{TLD}/auth"
    jsonbody = {"username": username, "password": password}
    response = requests.post(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
        print(data)
        if data["status"] == "success" and data["auth"] == True and "colour" in data:
            print("here")
            await websocket.send(data["colour"])
            print("4")
        else:
            await websocket.send("false")

    else:
        print(f"Error: Request failed with status code {response.status_code}")


# def create_game(username):
#     url = f"{TLD}/game/create"
#     jsonbody = {"username": username}
#     response = requests.post(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


# def add_user_game(username, game_id):
#     url = f"{TLD}/game/add"
#     jsonbody = {"username": username, "game_id": game_id}
#     response = requests.post(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


# def change_score(username, game_id, score, kills, deaths):
#     url = f"{TLD}/game/update"
#     jsonbody = {
#         "username": username,
#         "game_id": game_id,
#         "score": score,
#         "kills": kills,
#         "deaths": deaths,
#     }
#     response = requests.patch(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


def change_colour(username, colour): #Made this non async - check
    url = (
        f"{TLD}/colour/update"
    )
    jsonbody = {"username": username, "colour": colour}
    response = requests.patch(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


# def change_filter(username, taps):
#     url = (
#         f"{TLD}/filter/modify"
#     )
#     jsonbody = {"username": username, "taps": taps}
#     response = requests.patch(url, verify=False, json=jsonbody)
#     if response.status_code == 200:
#         print(response)
#         data = response.json()
#         print(json.dumps(data, indent=4))
#     else:
#         print(f"Error: Request failed with status code {response.status_code}")


connected = set()


async def handler(websocket, path):
    connected.add(websocket)
    try:
        await asyncio.gather(FPGAdata(websocket), recv(websocket))
        #await asyncio.gather(FPGAdata(websocket))
    finally:
       connected.remove(websocket)


start_server = websockets.serve(handler, "localhost", 12000)

asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()

# game id
# score
