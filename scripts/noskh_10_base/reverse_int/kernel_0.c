int reverse_int(int num) {
    int result = 0;
    while (num > 0) {
        int remainder = num % 10;
        result = result * 10 + remainder;
        num /= 10;
    }
    return result;
}