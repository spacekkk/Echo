import sys
import random
def generate_example():
    len = random.randint(1, 20)
    elem_index = random.randint(0, len - 1)
    array = randomintarray(len, min=0,max=20)
    should_contain = random.randint(0, 1)

    if should_contain == 1:
        elem = array[elem_index]
    else:
        elem = array[0]
        while elem in array:
            elem = random.randint(1, 21)

    first_index = -1
    for i in range(len):
        if array[i] == elem and first_index == -1:
            first_index = i

    return (array, elem, first_index)


def get_fname():
	return "int search(int *arr, int v, int n)"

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
