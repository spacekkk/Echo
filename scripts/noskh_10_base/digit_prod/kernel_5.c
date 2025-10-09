int digit_prod(int n) {
    int result = 1;
    if (n < 2)
        return result;
    long long r8 = 3435973837LL;
    do {
        long long quotient = ((unsigned long long)n * (unsigned long long)r8) >> 35;
        int remainder = n - ((int)quotient * 10);
        result *= remainder;
        n = (int)quotient;
    } while (n > 19);
    return result;
}