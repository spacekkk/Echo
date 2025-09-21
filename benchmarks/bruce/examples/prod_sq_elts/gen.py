import sys
import random
def generate_example():
    length = random.randint(1, 10)
    array = randomintarray(length,min=-4,max=4)
    res = 1

    for i in range(length):
        res *= array[i]
        res *= array[i]

    return (array, res)


def get_fname():
	return "int prod_sq_elts(int *arr, int n)"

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
