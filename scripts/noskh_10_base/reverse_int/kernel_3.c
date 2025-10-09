int reverse_int(int n) {
    unsigned int rev = 0;
    if (n > 0) {
        const unsigned int divisor = 3435973837U;
        do {
            rev = rev * 10 + n % 10;
            n /= 10;
        } while (n > 0);
    }
    return rev;
}