void negate(int* array, int size) {
    if (size <= 0) return;

    int i = 0;
    if (size >= 8) {
        int chunked_size = size & -8;
        int* end_ptr = array + chunked_size;
        for (; array + i < end_ptr; i += 8) {
            array[i] = -array[i];
            array[i + 1] = -array[i + 1];
            array[i + 2] = -array[i + 2];
            array[i + 3] = -array[i + 3];
            array[i + 4] = -array[i + 4];
            array[i + 5] = -array[i + 5];
            array[i + 6] = -array[i + 6];
            array[i + 7] = -array[i + 7];
        }
    }

    for (; i < size; i++) {
        array[i] = -array[i];
    }
}