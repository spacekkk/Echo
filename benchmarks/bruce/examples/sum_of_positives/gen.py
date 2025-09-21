import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    result = [0] * len
    outindex = 0
    for i in range(len):
        if array[i] > 0:
            m = max(array[i], array2[i]);
            result[outindex] = array[i] + m;
            outindex += 1

    return (array, array2, result)


def get_fname():
	return "void sum_of_positives(int *arr, int *arr2, int *arrout, int n)"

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
