import time
from worker import Worker
import concurrent.futures
import math

class Master:

    def do_run(self, total_count : int, num_workers : int):

        start_time = time.time()

        tasks = []
        for i in range(int(num_workers)):
            tasks.append(Worker(total_count))

        with concurrent.futures.ThreadPoolExecutor(max_workers=1) as executor:
            # Exécution des tâches et récupération des résultats dans une liste de futures
            results = executor.map(lambda task: task.call(), tasks)


        # execut = concurrent.futures.ThreadPoolExecutor(num_workers)
        # results = [execut.submit(tasks)]
        total = 0

        for f in results :

            total+=f
            #total += f.result()

        pi = 4.0 * total / total_count / num_workers

        stop_time = time.time()

        print("Pi :", pi, "\n")
        print("Error :", (abs((pi - math.pi)) / math.pi), "\n")

        print("Ntot :", total_count * num_workers, "\n")
        print("Available processors :", num_workers, "\n")
        print("Time Duration (ms) :", stop_time - start_time, "\n")

        print((abs((pi - math.pi)) / math.pi), " ", total_count * num_workers, " ", num_workers, " ", (stop_time - start_time))

        #execut.shutdown()
        return total