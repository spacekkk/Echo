int array_sum(int* array, int n) {
    if (n <= 0) return 0;

    int sum = 0;
    int i;

    for (i = 0; i <= n - 8; i += 8) {
        sum += array[i + 0];
        sum += array[i + 1];
        sum += array[i + 2];
        sum += array[i + 3];
        sum += array[i + 4];
        sum += array[i + 5];
        sum += array[i + 6];
        sum += array[i + 7];
    }

    for (; i < n; ++i) {
        sum += array[i];
    }

    return sum;
}