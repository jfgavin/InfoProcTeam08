import asyncio
import websockets
import random
import requests
import json
from time import sleep

async def FPGAdata(websocket):
    while True:
    #hex = '-e8'
    #data = int(hex, 16)
    	data = random.randint(1, 10)
    	await asyncio.gather(*[websocket.send(str(data)) for websocket in connected])
    #print("sent data")
    
async def recv(websocket):
	while True:
    		message = await websocket.recv()
    		print(message)

async def score_req():
   while True:
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/game/all_scores/1709913028"
    response = requests.get(url, verify=False)
    if response.status_code == 200:
       print(response)
       data = response.json()
       print(json.dumps(data, indent=4))
    else:
       print(f"Error: Request failed with status code {response.status_code}")
    await asyncio.sleep(1)

async def tappedmf():
   while True:
    url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/filter/get"
    jsonbody = {"username": "Arav"}
    response = requests.get(url, verify=False, json=jsonbody)
    if response.status_code == 200:
       print(response)
       data = response.json()
       print(json.dumps(data, indent=4))
    else:
       print(f"Error: Request failed with status code {response.status_code}")
    await asyncio.sleep(1)

connected = set()

async def handler(websocket, path):
    connected.add(websocket)
    try:
    	await asyncio.gather(FPGAdata(websocket), recv(websocket), score_req(), tappedmf())
    finally:
        connected.remove(websocket)

start_server = websockets.serve(handler, "localhost", 12000)

asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()

#game id 
#score
