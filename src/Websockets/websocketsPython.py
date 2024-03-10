import asyncio
import websockets
import random
import requests
import json
import random
from time import sleep
import intel_jtag_uart

x, y, z = 0, 0, 0
try:
    ju = intel_jtag_uart.intel_jtag_uart()
except Exception as e:
    print(e)
    exit()


async def FPGAdata(websocket):
    while True:
        ju.write("".encode())
        data = str(ju.read())
        start = data.find("(")
        end = data.find(")")
        while end < start:
            end += data[end + 1 :].find(")") + 1
        last = data[start + 1 : end]
        await asyncio.gather(*[websocket.send(last) for websocket in connected])


async def recv(websocket):
    while True:
        message = await websocket.recv()
        print(message)
        score_req(game_id)
        tappedmf(username)
        add_user(username, password)
        auth(username, password)
        create_game(username)
        add_user_game(username, game_id)
        change_score(username, game_id, score, kills, deaths)
        change_colour(username, colour)
        change_filter(username, taps)


def score_req(game_id):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/game/all_scores/{game_id}"
    response = requests.get(url, verify=False)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def tappedmf(username):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/filter/get"
    jsonbody = {"username": username}
    response = requests.get(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def add_user(username, password):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/add_user"
    jsonbody = {"username": username, "password": password}
    response = requests.get(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def auth(username, password):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/auth"
    jsonbody = {"username": username, "password": password}
    response = requests.post(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def create_game(username):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/game/create"
    jsonbody = {"username": username}
    response = requests.post(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def add_user_game(username, game_id):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/game/add"
    jsonbody = {"username": username, "game_id": game_id}
    response = requests.post(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def change_score(username, game_id, score, kills, deaths):
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/game/update"
    jsonbody = {
        "username": username,
        "game_id": game_id,
        "score": score,
        "kills": kills,
        "deaths": deaths,
    }
    response = requests.patch(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def change_colour(username, colour):
    url = (
        "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/colour/update"
    )
    jsonbody = {"username": username, "colour": colour}
    response = requests.patch(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


def change_filter(username, taps):
    url = (
        "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/filter/modify"
    )
    jsonbody = {"username": username, "taps": taps}
    response = requests.patch(url, verify=False, json=jsonbody)
    if response.status_code == 200:
        print(response)
        data = response.json()
        print(json.dumps(data, indent=4))
    else:
        print(f"Error: Request failed with status code {response.status_code}")


connected = set()


async def handler(websocket, path):
    connected.add(websocket)
    try:
        await asyncio.gather(FPGAdata(websocket), recv(websocket))
    finally:
        connected.remove(websocket)


start_server = websockets.serve(handler, "localhost", 12000)

asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()

# game id
# score
