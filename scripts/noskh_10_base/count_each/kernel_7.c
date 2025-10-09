void count_each(int n, int *arr) {
    if (n <= 0) return;
    do {
        int quotient = (n * 3435973837ULL) >> 35;
        int remainder = n - (quotient * 10);
        arr[remainder]++;
        n = quotient;
    } while (n > 9);
}