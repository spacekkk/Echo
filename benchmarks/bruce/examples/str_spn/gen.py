import sys
import random
def generate_example():
    array_len = random.randint(1, 30)
    len2 = random.randint(1, array_len)

    arr1 = list(randomstring(array_len))
    arr2 = list(randomstring(len2))
    len_in_array = random.randint(1, array_len)

    for i in range(len_in_array):
        character = arr2[random.randint(0, len2- 1)]
        arr1[i] = character

    return (''.join(arr1), ''.join(arr2), len_in_array)


def get_fname():
	return "int str_spn(char *a, char *b)"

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
