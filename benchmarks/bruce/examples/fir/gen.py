import sys
import random
def generate_example():
    N = int(random.randint(2, 20))

    inarr = randomintarray(N, min=-5, max=5)
    outarr = [0] * N
    coeffs = randomintarray(N, min=-5, max=5)

    for n in range(N):
        outarr[n] = 0
        for i in range(0, N - 1):
            outarr[n] += coeffs[i] * inarr[N - 1 - i]

    return (inarr, outarr, coeffs, N, outarr)


def get_fname():
	return "void fir(int *in, int *out, int *coefs, int N)"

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
