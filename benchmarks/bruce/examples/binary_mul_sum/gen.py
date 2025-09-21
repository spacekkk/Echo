import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    arr1 = randomintarray(len, max=1)
    arr2 = randomintarray(len, max=1)

    sum = 0
    for i in range(0, len):
        sum += (arr1[i] + arr2[i]) * arr1[i]
    return (arr1, arr2, len, sum)


def get_fname():
	return "int binary_mul_sum(int *arr1, int *arr2, int n)"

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
