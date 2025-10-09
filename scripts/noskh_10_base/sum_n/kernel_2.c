int sum_n(int n) {
    if (n <= 0) {
        return 0;
    }
    int temp1 = n - 1;
    int temp2 = n - 2;
    long long product = (long long) temp1 * temp2;
    int sum = (temp1 * temp1) >> 1;
    return n + sum - (int) product;
}