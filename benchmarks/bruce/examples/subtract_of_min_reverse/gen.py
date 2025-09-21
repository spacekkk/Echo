import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    result = []
    for i in range(len):
        e1 = array[i]
        e1_rev = array[len - i - 1]
        e2 = array2[i]

        result.append(e1 - (e1_rev if (e1_rev < e2) else e2))

    return (array, array2, result)


def get_fname():
	return "void subtract_of_min_reverse(int *arr, int *arr2, int *arrout, int n)"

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
