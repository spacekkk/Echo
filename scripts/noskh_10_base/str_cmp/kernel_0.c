int str_cmp(const char *s1, const char *s2) {
    while (*s1) {
        unsigned char c1 = *s1;
        unsigned char c2 = *s2;
        if (c2 == '\0') return 1;
        int diff = c1 - c2;
        if (diff != 0) return diff;
        s1++;
        s2++;
    }
    if (*s2 != '\0') return -1;
    return 0;
}