void count_each(int n, int *arr) {
    if (n <= 0) return;
    const unsigned int divisor = 3435973837U;

    while (n > 9) {
        unsigned long long idx = (unsigned long long)n * divisor;
        idx >>= 35;
        int remainder = n - ((int)idx * 5 + (int)idx);
        arr[remainder]++;
        n = (int)idx;
    }
}