int count_odds(int *array, int size) {
    int count = 0;
    if (size <= 0) {
        return count;
    }

    int vectorized_end = size & ~7;
    for (int i = 0; i < vectorized_end; i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (array[i+j] % 2 != 0) {
                count++;
            }
        }
    }

    for (int i = vectorized_end; i < size; ++i) {
        if (array[i] % 2 != 0) {
            count++;
        }
    }

    return count;
}