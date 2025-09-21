import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    out = []
    for i in range(len):
        x = array[i] - array2[i]
        if (x % 2 == 0):
          out.append(x * array2[i])
    return (array, array2, out)


def get_fname():
	return "void multiply_evens(int *arr, int *arr2, int n, int *out)"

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
