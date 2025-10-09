void vrecip(float *array, int size) {
    if (size <= 0) return;
    int i = 0;
    int limit = size / 4;
    if (limit >= 1) {
        int limitEven = limit & ~1;
        for (; i < limitEven * 4; i += 8) {
            array[i] = 1.0f / array[i];
            array[i+1] = 1.0f / array[i+1];
            array[i+2] = 1.0f / array[i+2];
            array[i+3] = 1.0f / array[i+3];
            array[i+4] = 1.0f / array[i+4];
            array[i+5] = 1.0f / array[i+5];
            array[i+6] = 1.0f / array[i+6];
            array[i+7] = 1.0f / array[i+7];
        }
        if ((limit & 1) == 1) {
            array[i] = 1.0f / array[i];
            array[i+1] = 1.0f / array[i+1];
            array[i+2] = 1.0f / array[i+2];
            array[i+3] = 1.0f / array[i+3];
            i += 4;
        }
    }
    for (; i < size; ++i) {
        array[i] = 1.0f / array[i];
    }
}