import sys
import random
def generate_example():
    array_len = random.randint(1, 30)
    len2 = random.randint(1, array_len)

    arr1 = randomstring(array_len)
    arr2 = randomstring(len2)

    c = 0
    for char in arr2:
        if char in arr1:
            break
        c += 1

    return (arr1, arr2, c)


def get_fname():
	return "int str_cspn(char *a, char *b)"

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
