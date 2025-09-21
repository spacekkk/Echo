import sys
import random
def generate_example():
    array_len = random.randint(1, 30)

    arr1 = []
    diff = random.randint(0, 10)
    res = []

    for i in range(array_len):
        n = random.randint(-10, 10)
        arr1.append(n)
        res.append(n + diff)

    return (arr1, diff, array_len, res)


def get_fname():
	return "void add(int *list, int val, int n)"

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
