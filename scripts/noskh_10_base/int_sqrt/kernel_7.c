unsigned int int_sqrt(unsigned int n) {
    unsigned int x = 4294967295U;
    unsigned int result = 4294967295U;

    if ((int)n < 0) {
        return 4294967295U;
    }

    do {
        result++;
        n -= result;
        n += x;
        x--;
    } while ((int)x >= 0);

    return result;
}