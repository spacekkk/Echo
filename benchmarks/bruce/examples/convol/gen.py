import sys
import random
def generate_example():
    M = int(random.randint(2, 6))
    K = int(random.randint(2, 6))

    inarr = randomintarray(M)
    karr = randomintarray(K)
    sumarr = [0] * M

    for i in range(M):
        sum = 0
        for j in range(K):
            idx = i - j
            ival = 0 if i - j < 0 else inarr[idx]
            sum += ival * karr[j]
        sumarr[i] = sum

    return (M, K, inarr, karr, sumarr, sumarr)


def get_fname():
	return "void convol(int M, int K, float *in, float *k, float *o)"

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
