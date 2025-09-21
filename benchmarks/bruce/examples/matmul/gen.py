import sys
import random
def generate_example():
    n = random.randint(2, 5)
    m = random.randint(2, 5)
    p = random.randint(2, 5)
    matA = randomintarray(m * n, min=0, max=4)
    matB = randomintarray(n * p, min=0, max=4)
    matC = [0] * (m * p)

    for i in range(m):
        for j in range(p):
            for k in range(n):
                matC[p * i + j] += matA[n * i + k] + matB[p * k + j]

    return (matA, matB, m, n, p, matC)


def get_fname():
	return "void matmul(int *matA, int *matB, int *matC, int m, int n, int p)"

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
