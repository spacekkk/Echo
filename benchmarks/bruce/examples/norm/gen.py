import sys
import random
def generate_example():
    array_len = random.randint(1, 30)
    arr = randomintarray(array_len, min=1)
    output = randomintarray(array_len)
    output_orig = output[:]

    size = 0
    for e in arr:
        size += e

    for i in range(len(output)):
        output[i] = (100 * output[i]) // size

    return (arr, output_orig, output)


def get_fname():
	return "void norm(float *vec, float *o, int n)"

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
