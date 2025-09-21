import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    negsum = [0] * len
    negsum_count = 1;
    for i in range(len):
        negsum_count -= array[i];
        negsum[i] = negsum_count;

    result = []
    for i in range(len):
        e1 = array[i]
        e2 = array2[i]
        n1 = negsum[i]
        m = max(e1, e2)

        result.append(n1 + m)

    return (array, array2, result, len, result)


def get_fname():
	return "void elementwise_sum_of_negated_sum_and_max(int *arr, int *arr2, int *arrout, int n)"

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
