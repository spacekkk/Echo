int digit_prod(int n) {
    int result = 1;
    while (n >= 2) {
        int temp = n;
        int quotient = (long long)temp * 3435973837ULL >> 35;
        int remainder = temp - quotient * 10;
        result *= remainder;
        n = quotient;
    }
    return result;
}