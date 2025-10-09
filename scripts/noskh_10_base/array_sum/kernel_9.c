int array_sum(int *array, int n) {
    if (n <= 0) return 0;

    int sum = 0;
    
    for (int i = 0; i < n; i++)
        sum += array[i];

    return sum;
}