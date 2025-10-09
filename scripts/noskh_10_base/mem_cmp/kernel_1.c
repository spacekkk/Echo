int mem_cmp(const char *s1, const char *s2, int n) {
    if (n <= 0) {
        return 0;
    }

    const unsigned char *p1 = (const unsigned char *)s1;
    const unsigned char *p2 = (const unsigned char *)s2;

    while (n > 1) {
        if (*p1 != *p2) {
            return *p1 - *p2;
        }
        p1++;
        p2++;
        n--;
    }

    if (n == 1) {
        return *p1 - *p2;
    }

    return 0;
}