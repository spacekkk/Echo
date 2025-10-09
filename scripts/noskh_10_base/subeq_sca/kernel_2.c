void subeq_sca(int *array, int scalar, int length) {
    if (length <= 0)
        return;

    int end = length;
    if (length >= 8) {
        int simd_count = (length / 8) * 8;
        int i;
        for (i = 0; i < simd_count; i += 8) {
            array[i] -= scalar;
            array[i+1] -= scalar;
            array[i+2] -= scalar;
            array[i+3] -= scalar;
            array[i+4] -= scalar;
            array[i+5] -= scalar;
            array[i+6] -= scalar;
            array[i+7] -= scalar;
        }
        for (; i < length; ++i) {
            array[i] -= scalar;
        }
    } else {
        for (int i = 0; i < end; ++i) {
            array[i] -= scalar;
        }
    }
}