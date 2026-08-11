import random

def test(x):
    for i in range(x):
        print(random.randrange(1,100))


def t2():
    for j in range(10):
        test(j)
