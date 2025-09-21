import sys
import random
def generate_example():
    len = random.randint(1, 20)
    elem_index = random.randint(0, len - 1)
    array = randomintarray(len, min=0,max=20)

    elem = array[elem_index]
    # Make sure this is the first index
    for i in range(len):
        if array[i] == elem:
            if i < elem_index:
                i = elem_index

    return (array, elem, elem_index)


def get_fname():
	return "char *mem_chr(char *str, char c, int n)"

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
