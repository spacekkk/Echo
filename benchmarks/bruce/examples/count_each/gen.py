import sys
import random
def generate_example():
    n = random.randint(1, 100)
    orig = n

    res = [0] * 10

    while n > 0:
        dig = n % 10
        res[dig] += 1
        n = n // 10

    return (n, orig, res)


def get_fname():
	return "void count_each(int n, int *counts)"

def randomfloatarray(len):
    arr = []
    for i in range(len):
        arr.append(random.random() * 10.0)

    return arr


def randomintarray(len, min=0, max=10):
    arr = []
    for i in range(len):
        arr.append(random.randint(min, max))

    return arr


def randomstring(length):
    arr = []
    for i in range(length):
        arr.append(random_char())
    return ''.join(arr)

def random_char():
    alphabet = 'abcdefghijklmnopqrstuvwxyzABCDEFGHJIKLMNOPQRSTUVWXYZ '
    return alphabet[random.randint(0, len(alphabet) - 1)]
