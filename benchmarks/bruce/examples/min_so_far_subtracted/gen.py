import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len)
    array2 = randomintarray(len)

    min_so_far_array = []
    min_so_far = 1

    for i in range(len):
        min_so_far = min_so_far if (min_so_far < array[i]) else 1
        min_so_far_array.append(min_so_far)

    #  Now, compute the max of the two
    max_of_min_so_far_and_other_array = []
    for i in range(len):
        m1 = min_so_far_array[i]
        m2 = array2[i]
        max = m1 if (m1 > m2) else m2
        max_of_min_so_far_and_other_array.append(max)

    result = []
    for i in range(len):
        result.append(min_so_far_array[i] - max_of_min_so_far_and_other_array[i])

    return (array, array2, result)


def get_fname():
	return "void min_so_far_subtracted(int *arr, int *arr2, int *result, int n)"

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
