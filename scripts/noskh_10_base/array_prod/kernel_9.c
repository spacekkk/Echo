int array_prod(int *array, int size) {
    if (size <= 0) {
        return 1;
    }

    int product = 1;
    for (int i = 0; i < size; ++i) {
        product *= array[i];
    }

    return product;
}