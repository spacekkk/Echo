import sys
import random
def generate_example():
    m = random.randint(2, 5)
    n = random.randint(2, 5)
    val = random.randint(2, 5)
    matA = randomintarray(m * n)
    matB = [0] * (m * n)

    for i in range(m):
        for j in range(n):
            matB[n * i + j] = matA[n * i + j] * val

    return (matA, m, n, val, matB)


def get_fname():
	return "void matmul_sca(int *matA, int *matB, int val, int m, int n)"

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
