import sys
import random
def generate_example():
    array_len = random.randint(1, 4)

    arr1 = []
    res = 1

    for i in range(array_len):
        n = random.randint(-4, 4)
        arr1.append(n)
        res *= n

    return (arr1, array_len, res)


def get_fname():
	return "int array_prod(int *arr, int n)"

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
