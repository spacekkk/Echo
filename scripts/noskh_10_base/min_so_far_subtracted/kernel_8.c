void min_so_far_subtracted(int *input1, int *input2, int *output, int size) {
    if (size <= 0) return;

    int *buffer = (int *)alloca(((size + 3) & ~0x3) * sizeof(int));
    for (int i = 0; i < size; i++) {
        buffer[i] = 1;
    }

    int step = 8;
    for (int i = 0; i < size - step + 1; i += step) {
        for (int j = 0; j < step; j++) {
            buffer[i + j] = input1[i + j] < input2[i + j] ? input1[i + j] : input2[i + j];
        }
        input1 += step;
        input2 += step;
    }

    for (int i = (size / step) * step; i < size; i++) {
        buffer[i] = input1[i] < input2[i] ? input1[i] : input2[i];
    }

    input1 -= size;
    for (int i = 0; i < size - step + 1; i += step) {
        for (int j = 0; j < step; j++) {
            output[i + j] = input1[i + j] - buffer[i + j];
        }
        input1 += step;
        buffer += step;
    }

    for (int i = (size / step) * step; i < size; i++) {
        output[i] = input1[i] - buffer[i];
    }
}