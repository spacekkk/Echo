int reverse_int(int x) {
    int result = 0;
    while (x > 0) {
        int quotient = x / 10;
        int remainder = x - quotient * 10;
        result = result * 10 + remainder;
        x = quotient;
    }
    return result;
}