int reverse_int(int n) {
    int result = 0;
    while (n > 0) {
        int quotient = n / 10;
        int remainder = n % 10;
        result = result * 10 + remainder;
        n = quotient;
    }
    return result;
}