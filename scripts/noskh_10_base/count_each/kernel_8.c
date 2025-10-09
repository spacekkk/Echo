void count_each(int n, int *arr) {
    if (n <= 0) return;
    long long multiplier = 3435973837LL;
    
    while (n > 9) {
        long long tmp = ((long long)n * multiplier) >> 35;
        int quotient = (int)tmp;
        int remainder = n - quotient * 10;
        arr[remainder]++;
        n = quotient;
    }
}