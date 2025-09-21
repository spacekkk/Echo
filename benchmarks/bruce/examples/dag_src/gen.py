import sys
import random
def generate_example():
    graphsize = random.randint(1, 5)
    arrlen = graphsize ** 2
    array = randomintarray(arrlen, max=1)
    all_arr = []

    for i in range(graphsize):
        all = 1
        for j in range(graphsize):
            if array[i * graphsize + j] != 0:
                all = 0
        all_arr.append(all)

    return (array, graphsize, arrlen, all_arr)


def get_fname():
	return "void dag_src(int *a, int *b, int n)"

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
