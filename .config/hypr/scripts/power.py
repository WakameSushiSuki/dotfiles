import sys
import os

reboot = "-r" in sys.argv
p = input("Shutdown? [y/N] " if not reboot else "Reboot? [y/N] ")

if p.lower() == "y":
    if not reboot:
        os.system("poweroff")
    else:
        os.system("reboot")
