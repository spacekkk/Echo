unsigned int prod_sq_elts(int *array, int n) {
    if (n <= 0) {
        return 1;
    }
    unsigned int result = 1;
    unsigned int prod1 = 1;
    unsigned int prod2 = 1;
    unsigned int temp1, temp2;
    int full_sets = n / 8;
    int remainder = n % 8;
    
    for (int i = 0; i < full_sets; i++) {
        for (int j = 0; j < 8; j += 2) {
            temp1 = array[8 * i + j];
            temp2 = array[8 * i + j + 1];
            prod1 *= temp1 * temp1;
            prod2 *= temp2 * temp2;
        }
    }
    
    result *= prod1 * prod2;
    
    for (int i = full_sets * 8; i < full_sets * 8 + remainder; i++) {
        result *= array[i] * array[i];
    }
    
    return result;
}