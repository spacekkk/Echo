int digit_prod(int n) {
    int prod = 1;
    unsigned long long magic = 3435973837U;
    if (n >= 2) {
        do {
            int temp = n;
            unsigned long long quotient = (temp * magic) >> 35;
            int lower = temp - ((int)quotient * 10);
            prod *= lower;
            n = (int)quotient;
        } while (n > 19);
    }
    return prod;
}