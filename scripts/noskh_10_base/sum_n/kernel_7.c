int sum_n(int n) {
    if (n <= 0)
        return 0;
    int a = n - 1;
    int b = n - 2;
    long long c = (long long)a * b;
    a *= a;
    c >>= 1;
    a += n;
    a -= c;
    return a;
}