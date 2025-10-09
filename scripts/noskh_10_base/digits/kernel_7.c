int digits(int n) {
    int count = 0;
    unsigned int m;
    if (n > 0) {
        do {
            count++;
            m = (unsigned int)n * 3435973837ULL;
            n = m >> 35;
        } while (n > 9);
    }
    return count;
}