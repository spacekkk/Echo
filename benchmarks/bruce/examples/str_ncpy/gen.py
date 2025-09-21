import sys
import random
def generate_example():
    array_len = random.randint(1, 30)
    n = random.randint(1, 30)

    arr1 = randomstring(array_len)
    arr2 = [0] * min((array_len + 1), n + 1)
    if n < array_len:
        outarr = arr1[:n - 1]
    else:
        outarr = arr1
    return (arr1, arr2, n, outarr)


def get_fname():
	return "void str_ncpy(char *dst, char *src, int n)"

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
