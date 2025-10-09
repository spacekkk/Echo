unsigned int digits(int n) {
    unsigned int count = 0;
    if (n <= 0) return count;
    unsigned int divisor = 3435973837U;
    do {
        count++;
        n = (unsigned int)((unsigned long long)n * divisor >> 35);
    } while (n > 9);
    return count;
}