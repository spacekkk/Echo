int last_zero_idx(int *arr, int size) {
    if (size <= 0) {
        return 0;
    }

    int last_idx = 0;
    int max_aligned_idx = size & ~3;
    int unaligned_end = size - max_aligned_idx;

    for (int i = 0; i < max_aligned_idx; i += 4) {
        if (arr[i] == 0) last_idx = i;
        if (arr[i + 1] == 0) last_idx = i + 1;
        if (arr[i + 2] == 0) last_idx = i + 2;
        if (arr[i + 3] == 0) last_idx = i + 3;
    }

    for (int i = max_aligned_idx; i < size; ++i) {
        if (arr[i] == 0) last_idx = i;
    }

    return last_idx;
}