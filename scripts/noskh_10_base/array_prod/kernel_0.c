int array_prod(int * array, int size) {
    if (size <= 0) return 1;

    long i, product = 1;
    for (i = 0; i < size; i++) {
        product *= array[i];
    }
    return product;
}