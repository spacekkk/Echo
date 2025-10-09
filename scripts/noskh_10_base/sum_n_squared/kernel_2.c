int sum_n_squared(int n) {
    if (n <= 0) {
        return 0;
    }
    int a = n;
    int d = a - 1;
    int b = a - 2;
    
    int result = a;
    
    long long e = (long long)d * (d + 1) / 2;
    long long f = d * (d + 1) * (2 * d + 1) / 6;

    result = f * 3 - (a * b * d) + a * e + b * a;

    return result;
}