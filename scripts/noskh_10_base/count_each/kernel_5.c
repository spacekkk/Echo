void count_each(int n, int* arr) {
    if (n <= 0) return;
    long long multiplier = 3435973837;
    while (1) {
        int quotient = ((unsigned long long) n * multiplier) >> 35;
        int remainder = n - (quotient * 10);
        arr[remainder] += 1;
        if (n <= 9) break;
        n = quotient;
    }
}