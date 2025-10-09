void vrecip(float* array, int size) {
    if (size <= 0) return;

    int vec_loop_bound = size & ~3;
    int remainder = size & 3;
    int i = 0;

    while (i < vec_loop_bound) {
        array[i] = 1.0f / array[i];
        array[i+1] = 1.0f / array[i+1];
        array[i+2] = 1.0f / array[i+2];
        array[i+3] = 1.0f / array[i+3];
        i += 4;
    }

    if (remainder > 0) {
        do {
            array[vec_loop_bound] = 1.0f / array[vec_loop_bound];
            vec_loop_bound++;
            remainder--;
        } while (remainder > 0);
    }
}