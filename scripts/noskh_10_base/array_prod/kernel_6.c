int array_prod(int *array, int size) {
    if (size <= 0) return 1;
    
    int product = 1;
    int i = 0;
    
    while (i < size) {
        product *= array[i];
        i++;
    }
    
    return product;
}