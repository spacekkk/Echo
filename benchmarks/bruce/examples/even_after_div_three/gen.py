import sys
import random
def generate_example():
    len = random.randint(1, 10) * 2
    array = randomintarray(len, min=-50, max=50)
    drop = random.randint(1, len - 1)

    result = 0
    for item in array[drop:]:
        if (item // 3) % 2 == 0:
            result += 1

    return (array, len, drop, result)


def get_fname():
	return "int even_after_div_three(int *arr, int n, int drop)"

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
