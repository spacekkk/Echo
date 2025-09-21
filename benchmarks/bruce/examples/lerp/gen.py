import sys
import random
def generate_example():
    N = int(random.randint(2, 5))
    alpha = int(random.randint(-5, 5))

    out = [0] * N
    x = randomintarray(N)
    y = randomintarray(N)

    for i in range(N):
        out[i] = alpha * x[i] + (1 - alpha) * y[i]

    return (x, y, alpha, N, out)


def get_fname():
	return "void lerp(float *out, float *x, float *y, float alpha, int n)"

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
