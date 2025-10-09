void cube_in_place(int *array, int size) {
    if (size <= 0) return;

    int i = 0;
    while (i + 7 < size) {
        int *p = array + i;
        for (int j = 0; j < 8; ++j) {
            long long val = (long long)p[j];
            p[j] = val * val * val;
        }
        i += 8;
    }

    for (; i < size; ++i) {
        long long val = (long long)array[i];
        array[i] = val * val * val;
    }
}