int last_zero_idx(int* arr, int size) {
    if (size <= 0) {
        return 0;
    }
    int last_index = 0;
    int aligned_size = size & ~3;
    for (int i = 0; i < aligned_size; i += 4) {
        if (arr[i] == 0) last_index = i;
        if (arr[i + 1] == 0) last_index = i + 1;
        if (arr[i + 2] == 0) last_index = i + 2;
        if (arr[i + 3] == 0) last_index = i + 3;
    }
    for (int i = aligned_size; i < size; ++i) {
        if (arr[i] == 0) last_index = i;
    }
    return last_index;
}