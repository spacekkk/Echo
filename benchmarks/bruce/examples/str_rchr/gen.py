import sys
import random
def generate_example():
    len = random.randint(1, 20)
    string = list(randomstring(len))
    starting_ind_count = random.randint(0, len // 2)

    starting_char = string[0]
    replacement_char = starting_char
    while replacement_char == starting_char:
        replacement_char = random_char()

    for i in range(0, starting_ind_count):
        string[i] = starting_char

    # Make sure the next char is not the same as the
    # ones we are looking at.
    if string[starting_ind_count] == starting_char:
        string[starting_ind_count] = replacement_char

    return (''.join(string), starting_char, starting_ind_count)


def get_fname():
	return "char *str_rchr(char *str, char c)"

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
