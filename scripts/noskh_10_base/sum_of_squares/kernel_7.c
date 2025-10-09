int sum_of_squares(int *array, int size) {
    if (size <= 0) {
        return 0;
    }

    int sum = 0;
    int i;

    for (i = 0; i < (size / 8) * 8; i += 8) {
        sum += array[i] * array[i];
        sum += array[i + 1] * array[i + 1];
        sum += array[i + 2] * array[i + 2];
        sum += array[i + 3] * array[i + 3];
        sum += array[i + 4] * array[i + 4];
        sum += array[i + 5] * array[i + 5];
        sum += array[i + 6] * array[i + 6];
        sum += array[i + 7] * array[i + 7];
    }

    for (; i < size; i++) {
        sum += array[i] * array[i];
    }

    return sum;
}