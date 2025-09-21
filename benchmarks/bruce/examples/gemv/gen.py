import sys
import random
def generate_example():
    M = int(random.randint(2, 5))
    N = int(random.randint(2, 5))

    a = randomintarray(N * M, min=-3, max=3)
    x = randomintarray(N, min=-3, max=3)
    y = [0] * M

    for i in range(M):
        sum = 0
        for j in range(N):
            sum += a[j + i * N] * x[j]
        y[i] = sum

    return (M, N, a, x, y, y)


def get_fname():
	return "void gemv(int M, int N, float *A, float *x, float *y)"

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
