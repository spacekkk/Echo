int str_cmp(const char *s1, const char *s2) {
    while (*s1) {
        unsigned char c1 = (unsigned char)*s1;
        unsigned char c2 = (unsigned char)*s2;
        if (c1 != c2) {
            return (c1 < c2) ? -1 : 1;
        }
        s1++;
        s2++;
    }
    return *s2 ? -1 : 0;
}