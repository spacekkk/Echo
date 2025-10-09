int array_prod(int *array, int size) {
    if (size <= 0) return 1;

    int product = 1;
    int remainder = size % 8;
    int limit = size - remainder;

    for (int i = 0; i < limit; i += 8) {
        product *= array[i];
        product *= array[i + 1];
        product *= array[i + 2];
        product *= array[i + 3];
        product *= array[i + 4];
        product *= array[i + 5];
        product *= array[i + 6];
        product *= array[i + 7];
    }

    for (int i = limit; i < size; ++i) {
        product *= array[i];
    }

    return product;
}