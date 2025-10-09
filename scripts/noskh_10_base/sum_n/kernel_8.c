int sum_n(int n) {
    if (n <= 0) {
        return 0;
    }
    int x = n - 1;
    int y = n - 2;
    long long temp = (long long)x * y;
    int z = x * x;
    int result = n + z - (temp >> 1);
    return result;
}