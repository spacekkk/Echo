import sys
import random
def generate_example():
    array_len_1 = random.randint(1, 30)
    array_len_2 = random.randint(1, 30)

    arr1 = sorted(randomintarray(array_len_1))
    arr2 = sorted(randomintarray(array_len_2))

    outarr = sorted(arr1 + arr2)
    return (arr1, arr2, outarr)

def get_fname():
	return "void merge(int *a, int *b, int *o, int na, int nb)"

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
