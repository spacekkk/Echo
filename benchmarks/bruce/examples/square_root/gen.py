import sys
import math
import random
def generate_example():
    array_len = random.randint(1, 30)

    arr1 = []
    res = []

    for i in range(array_len):
        n = random.randint(1, 100)
        arr1.append(n)
        res.append(int(math.sqrt(n)))

    return (arr1, res)


def get_fname():
	return "void square_root(float *arr, int n)"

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
