void clamp(int *array, int size) {
    int i = 0;
    if (size <= 0) return;
    if (size >= 8) {
        int limit = (size & ~7);
        long inner_limit = (limit * 4) & ~31L;
        size = 0;
        while (size != inner_limit) {
            for (int j = 0; j < 8; j++) {
                if (array[size / 4 + j] < 0) {
                    array[size / 4 + j] = 0;
                }
            }
            size += 32;
        }
    }
    while (i < size) {
        if (array[i] < 0) {
            array[i] = 0;
        }
        i++;
    }
}