import asyncio
import websockets
from time import sleep
import json

async def FPGAdata():
    data = {
        "x": 5,
        "y": 6,
        "button": 1
    }
    send_val = json.dumps(data)
    await asyncio.gather(*[websocket.send(send_val) for websocket in connected])
    print("sent data")

connected = set()

async def handler(websocket, path):
    connected.add(websocket)
    try:
        while True:
            await FPGAdata()
            sleep(5)
    except:
        connected.remove(websocket)
    finally:
        connected.remove(websocket)

start_server = websockets.serve(handler, "localhost", 12000)

asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()

# recieved score data