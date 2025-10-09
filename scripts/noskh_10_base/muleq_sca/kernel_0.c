void muleq_sca(int *array, int multiplier, int length) {
    if (length <= 0) return;

    int i = 0;
    if (length >= 8) {
        int limit = (length & ~7);
        long long *ptr = (long long *)array;
        int num_blocks = (limit >> 3) + 1;
        for (int b = 0; b < num_blocks - 1; b += 2) {
            long long *block = ptr + 2 * b;
            for (int j = 0; j < 2; ++j) {
                long long *line = block + j;
                long long a0 = line[0];
                long long a1 = line[1];
                line[0] = (a0 & 0x00000000FFFFFFFFLL) * multiplier |
                          (a1 & 0xFFFFFFFF00000000LL);
                line[1] = (a0 & 0xFFFFFFFF00000000LL) |
                          (a1 & 0x00000000FFFFFFFFLL) * multiplier;
            }
        }

        i = limit;
    }

    for (; i < length; ++i) {
        array[i] *= multiplier;
    }
}