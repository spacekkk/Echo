unsigned int int_sqrt(unsigned int n) {
    if ((int)n < 0) {
        return 4294967295U;
    }
    unsigned int result = 4294967295U;
    unsigned int candidate = 4294967295U;
    do {
        result++;
        if (n < result) {
            break;
        }
        n -= result;
        n += candidate;
        candidate = candidate - 1;
    } while ((int)candidate >= 0);
    return result;
}