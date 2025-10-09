int sum_of_squares(int *array, int length) {
    if (length <= 0) {
        return 0;
    }

    int result = 0;
    int i;
    for (i = 0; i < (length & ~7); i += 8) {
        result += array[i] * array[i];
        result += array[i + 1] * array[i + 1];
        result += array[i + 2] * array[i + 2];
        result += array[i + 3] * array[i + 3];
        result += array[i + 4] * array[i + 4];
        result += array[i + 5] * array[i + 5];
        result += array[i + 6] * array[i + 6];
        result += array[i + 7] * array[i + 7];
    }
    
    for (; i < length; i++) {
        result += array[i] * array[i];
    }

    return result;
}