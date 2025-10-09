int sum_n(int n) {
    if (n <= 0) {
        return 0;
    }
    int x = n - 1;
    int y = n - 2;
    long long product = (long long)x * y;
    int half_product = product >> 1;
    int result = n + x * x - half_product;
    return result;
}