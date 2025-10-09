void diveq_sca(int* array, int length, int divisor) {
    if (length <= 0) return;

    int i = 0;

    for (; i <= length - 2; i += 2) {
        array[i] /= divisor;
        array[i + 1] /= divisor;
    }

    if (length % 2 != 0) {
        array[i] /= divisor;
    }
}