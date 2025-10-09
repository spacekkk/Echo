int last_zero_idx(int *array, int length) {
    if (length <= 0) {
        return 0;
    }

    int last_zero = 0;
    int index = 0;
    int limit = length & ~3;
    int extra = length & 3;

    while (index < limit) {
        if (array[index] == 0) last_zero = index;
        if (array[index + 1] == 0) last_zero = index + 1;
        if (array[index + 2] == 0) last_zero = index + 2;
        if (array[index + 3] == 0) last_zero = index + 3;
        index += 4;
    }

    while (extra--) {
        if (array[index] == 0) last_zero = index;
        index++;
    }

    return last_zero;
}