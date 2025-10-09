unsigned int int_sqrt(unsigned int num) {
    if ((int)num < 0) return 4294967295U;
    unsigned int x = 4294967295U;
    unsigned int res = 4294967295U;
    do {
        res++;
        num -= res;
        num += x;
        x--;
    } while ((int)x >= 0);
    return res;
}