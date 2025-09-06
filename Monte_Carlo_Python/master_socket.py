import time
from worker import Worker
import concurrent.futures
import math
import socket
import struct


class Master_Socket:

    if __name__ == "__main__":

        maxServer = 8
        tab_port = [25545, 25546, 25547, 25548, 25549, 25550, 25551, 25552]
        tab_total_workers = [None]*maxServer
        ip = "localhost"
        reader = [None]*maxServer
        writer = [None]*maxServer
        sockets = [None]*maxServer


        totalCount = 1600000
        numThreads = 1
        total = 0
        pi=math.pi


        numWorkers = maxServer
        s=None

        print("#########################################");
        print("# Computation of PI by MC method        #");
        print("#########################################");


        numWorkers = int(input("How many workers for computing PI (< maxServer): "))

        for i in range(numWorkers):

            sockets[i] = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sockets[i].connect((ip, tab_port[i]))
            print("SOCKET = " , sockets[i])

            #reader[i]=socket[i].recv(1024)
            #writer[i]=socket[i].send()

        numThrows = int(input("\n Number of throws per worker: "))

        totalCount=numThrows

        localCount = totalCount / numThreads
        totalCount_to_send = int(localCount)
        numWorkers_to_send = int(numThreads)

        message_repeat = "y"

        while message_repeat=="y":

            pi = 0.0
            total = 0

            startTime = time.time()

            for i in range(numWorkers):
                sockets[i].send(totalCount_to_send.to_bytes(4,byteorder='big')) # send localCount (number of throws per thread) to each worker
                sockets[i].send(numWorkers_to_send.to_bytes(4,byteorder='big')) # send number of threads to each worker


            for i in range(numWorkers):

                tab_total_workers[i] = int.from_bytes(sockets[i].recv(1024),byteorder='big')
                print("Client sent:" , tab_total_workers[i])


            for i in range(numWorkers):
                total += tab_total_workers[i]
                pi = 4.0 * total / totalCount / numWorkers
                stopTime = time.time()

            print("\ntotal threw in" , total)

            print("----------------------------")
            print("\nPi : " , pi)
            print("Error: " , (abs((pi - math.pi)) / math.pi) , "\n")

            print("Ntot: " , totalCount*numWorkers , numWorkers)
            print("Available processors: " , numWorkers)
            print("Time Duration (ms): " , (stopTime - startTime) , "\n")
            print("----------------------------")

            message_repeat=input("\n Repeat computation (y/N): ")

        for i in range (numWorkers):
            print("END") # send ending message
            zero=0
            sockets[i].send(zero.to_bytes(4, byteorder='big'))
            #sockets[i].send(b"END")
            sockets[i].close()
