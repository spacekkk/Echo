int sum_of_squares(int *array, int n) {
    int sum = 0;
    if (n <= 0) return sum;

    int limit = (n >= 8) ? n : 0;
    for (int i = 0; i < limit; ++i) {
        sum += array[i] * array[i];
    }
    
    return sum;
}