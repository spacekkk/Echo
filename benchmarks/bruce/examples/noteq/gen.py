import sys
import random
def generate_example():
    array_len = random.randint(1, 30)

    arr1 = randomintarray(array_len, min=0, max=100)
    arr2 = randomintarray(array_len, min=0, max=100)

    are_equal = random.randint(0, 1)
    if are_equal == 1:
        eq_index = random.randint(0, array_len - 1)
        arr2[eq_index] = arr1[eq_index]
    else:
        for i in range(array_len):
            if arr1[i] == arr2[i]:
                arr2[i] = arr2[i] + 1

    return (arr1, arr2, 1 - are_equal)


def get_fname():
	return "bool noteq(int *a, int *b, int n)"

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
