import sys
import random
def generate_example():
    arrlen = random.randint(1, 20)
    array = randomfloatarray(arrlen)

    res = []
    for i in range(len(array)):
        res.append(1 / array[i])

    return (array, arrlen, res)

def get_fname():
	return "void vrecip(float *arr, int n)"

def randomfloatarray(len):
    arr = []
    for i in range(len):
        arr.append(random.random() * random.random() * 10.0 + 1)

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
