int array_sum(int* array, int length) {
    if (length <= 0) {
        return 0;
    }

    int sum = 0;
    int i = 0;

    for (; i <= length - 8; i += 8) {
        sum += array[i];
        sum += array[i + 1];
        sum += array[i + 2];
        sum += array[i + 3];
        sum += array[i + 4];
        sum += array[i + 5];
        sum += array[i + 6];
        sum += array[i + 7];
    }

    for (; i < length; i++) {
        sum += array[i];
    }

    return sum;
}