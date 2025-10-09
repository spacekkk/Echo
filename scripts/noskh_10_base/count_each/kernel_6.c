void count_each(int n, int *arr) {
    if (n <= 0) return;
    do {
        int q = (int)(((unsigned long long)n * 3435973837ULL) >> 35);
        int r = n - (q * 10);
        arr[r]++;
        n = q;
    } while (n > 9);
}