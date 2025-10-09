void add(int *array, int increment, int length) {
    if (length <= 0) return;

    int i = 0;

    if (length >= 8) {
        int blocks = length / 8;

        for (i = 0; i < blocks * 8; i += 8) {
            for (int j = 0; j < 8; ++j) {
                array[i + j] += increment;
            }
        }
    }

    for (; i < length; ++i) {
        array[i] += increment;
    }
}