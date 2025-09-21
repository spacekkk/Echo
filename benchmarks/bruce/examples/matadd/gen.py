import sys
import random
def generate_example():
    N = random.randint(2, 5)
    M = random.randint(2, 5)
    arr1 = randomintarray(N * M)
    arr2 = randomintarray(N * M)
    newarr = [0] * (N * M)

    for i in range(N * M):
        newarr[i] = arr1[i] + arr2[i]

    return (arr1, arr2, N, M, newarr)


def get_fname():
	return "void matadd(int *matA, int *matB, int m, int n)"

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
