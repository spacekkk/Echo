import sys
import random
def generate_example():
    N = random.randint(2, 5)
    M = random.randint(2, 5)
    val = random.randint(2, 20)
    arr1 = [0] * (M * N)
    newarr = [0] * (N * M)

    for i in range(N * M):
        newarr[i] = val

    return (arr1, N, M, val, newarr)


def get_fname():
	return "void matinit(int *mat, int val, int m, int n)"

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
