int sum_n(int n) {
    if (n <= 0)
        return 0;
    int x = n - 1;
    int y = n - 2;
    long product = (long)x * y;
    int result = n + (x * x) - (product >> 1);
    return result;
}