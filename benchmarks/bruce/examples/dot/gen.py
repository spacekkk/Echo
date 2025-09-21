import sys
import random
def generate_example():
    array_len = random.randint(1, 4)

    arr1 = randomintarray(array_len, min=-3, max=3)
    arr2 = randomintarray(array_len, min=-3, max=3)
    res = 0

    for i in range(array_len):
        res += arr1[i] * arr2[i]

    return (arr1, arr2, array_len, res)


def get_fname():
	return "int dot(int *a, int *b, int n)"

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
