int mem_cmp(const char *s1, const char *s2, int n) {
    if (n <= 0) return 0;

    for (int i = 0; i < n; i++) {
        unsigned char c1 = (unsigned char)s1[i];
        unsigned char c2 = (unsigned char)s2[i];
        if (c1 != c2) {
            return c1 - c2;
        }
    }
    return 0;
}