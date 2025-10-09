int array_prod(int *array, int n) {
    if (n <= 0) {
        return 1;
    }

    int result = 1;
    int limit = n / 8 * 8;
    
    for (int i = 0; i < limit; i += 8) {
        result *= array[i];
        result *= array[i + 1];
        result *= array[i + 2];
        result *= array[i + 3];
        result *= array[i + 4];
        result *= array[i + 5];
        result *= array[i + 6];
        result *= array[i + 7];
    }

    for (int i = limit; i < n; i++) {
        result *= array[i];
    }

    return result;
}