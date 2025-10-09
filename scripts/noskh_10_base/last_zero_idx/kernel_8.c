int last_zero_idx(int *array, int size) {
    int last_index = -1;
    if (size <= 0) return last_index;
    int full_chunks = size & ~3;
    int remainder = size & 3;

    for (int i = 0; i < full_chunks; i += 4) {
        if (array[i] == 0) last_index = i;
        if (array[i + 1] == 0) last_index = i + 1;
        if (array[i + 2] == 0) last_index = i + 2;
        if (array[i + 3] == 0) last_index = i + 3;
    }
    for (int i = full_chunks; i < full_chunks + remainder; i++) {
        if (array[i] == 0) last_index = i;
    }
    return last_index;
}