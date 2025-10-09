int reverse_int(int n) {
    int result = 0;
    if (n <= 0) return result;
    while (n > 9) {
        long temp = (long)n * 3435973837;
        int quotient = (int)(temp >> 35);
        int remainder = n - 10 * quotient;
        result = result * 10 + remainder;
        n = quotient;
    }
    return result;
}