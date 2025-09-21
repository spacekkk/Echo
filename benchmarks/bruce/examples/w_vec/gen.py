import sys
import random
def generate_example():
    arrlen = random.randint(1, 20)
    array = randomintarray(arrlen)
    other_array = randomintarray(arrlen, min=1)
    m = random.randint(1, 20)
    n_arr = []

    for i in range(len(array)):
        n_arr.append(m * array[i] + other_array[i])

    return (array, other_array, m, n_arr)


def get_fname():
	return "void w_vec(float *a, float *b, float m, float *c, int n)"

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
