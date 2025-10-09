void vrecip(float* array, int size) {
    if (size <= 0) return;

    int i;
    float one = 1.0f;

    if (size >= 4) {
        int limit = size & ~3;
        int remainder = size - limit;

        for (i = 0; i < limit; i += 4) {
            array[i] = one / array[i];
            array[i + 1] = one / array[i + 1];
            array[i + 2] = one / array[i + 2];
            array[i + 3] = one / array[i + 3];
        }

        if (remainder) {
            for (; i < size; i++) {
                array[i] = one / array[i];
            }
        }
    } else {
        for (i = 0; i < size; i++) {
            array[i] = one / array[i];
        }
    }
}