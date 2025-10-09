int count_odds(int *array, int length) {
    if (length <= 0) {
        return 0;
    }
    
    int count = 0;
    int i;
    
    for (i = 0; i < (length & ~7); i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (array[i + j] % 2 != 0) {
                count++;
            }
        }
    }

    for (; i < length; ++i) {
        if (array[i] % 2 != 0) {
            count++;
        }
    }

    return count;
}