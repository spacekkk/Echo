void clamp(int *array, int size) {
    if (size <= 0) return;

    int groups = size / 8;
    int remaining = size % 8;

    for (int i = 0; i < groups * 8; i += 8) {
        for (int j = 0; j < 8; j++) {
            if (array[i + j] < 0) {
                array[i + j] = 0;
            }
        }
    }

    for (int i = groups * 8; i < groups * 8 + remaining; i++) {
        if (array[i] < 0) {
            array[i] = 0;
        }
    }
}