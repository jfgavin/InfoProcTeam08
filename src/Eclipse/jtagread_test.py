import datetime
import intel_jtag_uart
import re
import random
import time
import numpy as np
x, y, button, recv = 0, 0, 0, 0
average = 0
average_time = []
try:
    ju = intel_jtag_uart.intel_jtag_uart()

# "12,12"

except Exception as e:
    print(e)
    exit()



def extract_text_within_brackets(text):
    pattern = r'\((.*?)\)'  # Regular expression pattern to match text within parentheses
    match = re.search(pattern, text) #Return last
    if match:
        return match.group(1) #change so extracts the last
    else:
        return ""


def GetX():
    return x
def GetY():
    return y
def GetButton():
    return button
def GetRecv():
    return recv
while True:
    i = random.randint(10,99)
    #start = datetime.now()
    h = ju.read()
    #start = time.time()
    #end  = datetime.now()
    #difference = end - start
    #print(difference.total_seconds())
    #ju.write(''.encode())
    ju.write('(04,65,0.5,0.5)\0'.encode())
    #end = time.time()
    #print("here")
    if h != b'':
        coordinate = extract_text_within_brackets(str(h))
        if coordinate != "":
            h = coordinate.split(",")
            print(h)
            # x = h[0]
            # y = h[1]
            # button = h[2] #Call setters to update in real time
            # recv = h[3:]
            
            # #Getters can be used to get at any time
            # print("x:", x)
            # print("y:", y)
            # print("button:", button)
            # print("recv:", recv)




