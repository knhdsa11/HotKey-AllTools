import keyboard
import os

def open_cmd():
    os.chdir("d:\cmd")
    os.system("start calculator.exe")

keyboard.add_hotkey("ctrl+shift+q", open_cmd)
keyboard.wait()
