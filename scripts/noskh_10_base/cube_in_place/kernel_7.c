void cube_in_place(int *array, int size) {
    if (size <= 0) return;

    int limit = size >= 8 ? size - (size % 8) : 0;
    for (int i = 0; i < limit; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int x = array[i + j];
            array[i + j] = x * x * x;
        }
    }
    
    for (int i = limit; i < size; ++i) {
        int x = array[i];
        array[i] = x * x * x;
    }
}