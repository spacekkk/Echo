void replace_last(int *array, int n) {
    if (n <= 0) return;

    int last_val = array[n - 1];
    int num_replace = n >= 8 ? n - (n % 8) : 0;
    int remainder_start = num_replace;
    int remainder_count = n % 8;

    for (int i = 0; i < remainder_start; i += 8) {
        int limit = i + 8;
        while (i < limit) {
            array[i++] = last_val;
        }
    }

    while (remainder_count-- > 0) {
        array[remainder_start++] = last_val;
    }
}