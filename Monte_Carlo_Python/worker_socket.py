import time
from worker import Worker
import concurrent.futures
import math
import master
import socket
import struct

class Worker_Socket:


    if __name__ == "__main__":

        host = 'localhost'
        port = 25545
        isRunning = True


        s= socket.socket(socket.AF_INET, socket.SOCK_STREAM)

        s.bind((host, port))

        s.listen(1)


        s, addr = s.accept()

        print("Connexion reçue de :", addr)
        #s.send(b"bonjour")

        # rep=s.recv(1024)
        # print(struct.unpack('d',rep))
        # rep = s.recv(1024)
        # print(struct.unpack('d', rep))




        str=None
        str2=None

        while isRunning:
            total=0

            str=int.from_bytes(s.recv(1024),byteorder='big')
            if str!=0:

                print("Server receives totalCount = " ,  str)
                str2 = int.from_bytes(s.recv(1024),byteorder='big')
                print("Server receives numWorkers = " ,  str2)

                print("----------------------------")
                #master= master.Master()
                total = master.Master().do_run(str, str2)
                print("total =",total)
                print("----------------------------")
                s.send(total.to_bytes(4, byteorder='big'))

            else:
                isRunning=False

        s.close()




