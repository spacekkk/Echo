import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    diff_so_far = 10000
    for i in range(len):
        diff = array[i] - array2[i]
        if diff < diff_so_far:
            diff_so_far = diff

    out = []
    for i in range(len):
        out.append(array[i] - diff_so_far)
    return (array, array2, out)


def get_fname():
	return "void multiply_min_diff(int *arr, int *arr2, int n, int *out)"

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
