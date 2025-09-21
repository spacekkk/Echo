import sys
import random
def generate_example():
    len = random.randint(1, 20)
    len2 = random.randint(1, 20)
    str1 = randomstring(len)
    str2 = randomstring(len2)

    return (str1, str2, str1 + str2)


def get_fname():
	return "void str_cat(char *out, char *src)"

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
