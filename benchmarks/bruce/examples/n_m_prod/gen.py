import sys
import random
def generate_example():
    n = random.randint(1, 6)
    m = random.randint(n + 1, n + 3)

    res = 1

    for i in range(n, m):
        res *= i

    return (n, m, res)


def get_fname():
	return "int n_m_prod(int n, int m)"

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
