int sum_abs(int *arr, int len) {
    if (len <= 0) return 0;

    int sum = 0;
    long i = 0;

    // Uses vectorized instructions for blocks of 8
    for (; i <= len - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int value = arr[i + j];
            sum += value < 0 ? -value : value;
        }
    }

    // Process the remaining elements
    for (; i < len; ++i) {
        int value = arr[i];
        sum += value < 0 ? -value : value;
    }

    return sum;
}