import sys
import random
import math
def generate_example():
    array_len = random.randint(1, 3)
    arr = randomintarray(array_len, max=5)

    len = 0
    for e in arr:
        len += e * e

    return (arr, int(math.sqrt(len)))


def get_fname():
	return "float len_sq(float *arr, int n)"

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
