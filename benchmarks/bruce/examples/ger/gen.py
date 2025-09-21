import sys
import random
def generate_example():
    M = int(random.randint(2, 5))
    N = int(random.randint(2, 5))

    a = [0] * (M * N)
    x = randomintarray(M)
    y = randomintarray(N)

    for i in range(M):
        for j in range(N):
            a[j + i * N] = x[i] * y[j]

    return (M, N, x, y, a)


def get_fname():
	return "void ger(int m, int n, float *x, float *y, float *a)"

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
