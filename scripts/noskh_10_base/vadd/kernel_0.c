void vadd(int *a, int *b, int *result, int n) {
    if (n <= 0) return;

    int remainder = n % 8;
    int i = 0;

    // Process each element if the size is below the vectorized threshold
    while (i < remainder) {
        result[i] = a[i] + b[i];
        i++;
    }

    // Process in chunks of 8 integers
    for (; i < n; i += 8) {
        result[i] = a[i] + b[i];
        result[i + 1] = a[i + 1] + b[i + 1];
        result[i + 2] = a[i + 2] + b[i + 2];
        result[i + 3] = a[i + 3] + b[i + 3];
        result[i + 4] = a[i + 4] + b[i + 4];
        result[i + 5] = a[i + 5] + b[i + 5];
        result[i + 6] = a[i + 6] + b[i + 6];
        result[i + 7] = a[i + 7] + b[i + 7];
    }
}