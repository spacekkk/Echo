import sys
import random
def generate_example():
    len = random.randint(1, 6)
    array = randomintarray(len, min=1, max=5)
    array2 = randomintarray(len, min=1, max=5)

    sum = 0
    for i in range(len):
        sum += array2[i] * (array[i] // 3)

    return (array, array2, sum)


def get_fname():
	return "int sum_of_lists_multiplied_after_dividing_by_three(int *arr, int *arr2, int n)"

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
