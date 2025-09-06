import random

class Worker:

    def __init__(self, numIterations : int):
        self.numIterations = numIterations

    def call(self):

        circle_count = 0
        prng = random.Random()

        for i in range(self.numIterations):

            x = prng.random()
            y = prng.random()

            if (x * x + y * y) < 1:
                circle_count += 1

        return circle_count