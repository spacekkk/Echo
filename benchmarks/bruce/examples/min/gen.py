import sys
import random
def generate_example():
    len = random.randint(1, 20)
    array = randomintarray(len, min=-100, max=100)
    idx = 0
    min = 1000000
    for i in range(len):
        if array[i] < min:
            min = array[i]
            idx = i

    return (array, idx, min)


def get_fname():
	return "int min(int *arr, int n)"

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
