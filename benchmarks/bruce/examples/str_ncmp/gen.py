import sys
import random
def generate_example():
    array_len = random.randint(1, 30)
    len2 = random.randint(1, 30)

    arr1 = list(randomstring(array_len))
    arr2 = list(randomstring(len2))
    n = random.randint(1, 30)
    within_range_n = min(n, min(array_len, len2))

    are_equal = random.randint(0, 1)
    if are_equal == 1 or (array_len == len2 and arr1[:within_range_n] == arr2[:within_range_n]):
        res = 1
        for i in range(within_range_n):
            arr2[i] = arr1[i]
        if within_range_n < n:
            while len(arr2) > len(arr1):
                del arr2[-1]
            while len(arr1) > len(arr2):
                del arr1[-1]
    else:
        res = 0
    return (''.join(arr1), ''.join(arr2), n, res)


def get_fname():
	return "int str_ncmp(char *a, char *b, int n)"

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
