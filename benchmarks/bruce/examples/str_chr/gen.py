import sys
import random
def generate_example():
    len = random.randint(1, 20)
    elem_index = random.randint(0, len - 1)
    string = randomstring(len)
    should_contain = random.randint(0, 1)

    if should_contain == 1:
        elem = string[elem_index]
    else:
        elem = string[0]
        tries = 0
        while elem in string:
            tries += 1
            elem = random_char()
            if tries == 100:
                should_contain = 1
                break

    return (string, elem, should_contain)


def get_fname():
	return "char *str_chr(char *str, char c)"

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
