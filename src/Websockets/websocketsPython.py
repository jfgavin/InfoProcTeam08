import asyncio
import websockets
import random

async def FPGAdata():
    data = random.randint(1,1000)
    await asyncio.gather(*[websocket.send(str(data)) for websocket in connected])
    print("sent data")

connected = set()

async def handler(websocket, path):
    connected.add(websocket)
    try:
        await FPGAdata()
    finally:
        connected.remove(websocket)

start_server = websockets.serve(handler, "localhost", 12000)

asyncio.get_event_loop().run_until_complete(start_server)
asyncio.get_event_loop().run_forever()
