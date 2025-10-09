int mem_cmp(const unsigned char *s1, const unsigned char *s2, int n) {
    int diff = 0;

    if (n <= 0) return 0;

    while (n > 1) {
        if ((diff = *s1 - *s2) != 0)
            return diff;
        s1++;
        s2++;
        n -= 2;
    }

    if (n == 1) {
        return (*s1 - *s2);
    }

    return 0;
}