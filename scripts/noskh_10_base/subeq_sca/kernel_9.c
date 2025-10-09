void subeq_sca(int *array, int value, int size) {
    if (size <= 0) {
        return;
    }

    int i = 0;
    if (size >= 8) {
        int end_aligned = size & -8;
        int num_blocks = end_aligned / 8;
        do {
            for (int j = 0; j < 8; j++) {
                array[i++] -= value;
            }
            num_blocks--;
        } while (num_blocks > 0);

        if ((size & 1) != 0) {
            array[i++] -= value;
        }
        
        if (end_aligned < size) {
            for (int j = end_aligned; j < size; j++) {
                array[j] -= value;
            }
        }
    } else {
        for (int j = 0; j < size; j++) {
            array[i++] -= value;
        }
    }
}