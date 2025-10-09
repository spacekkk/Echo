int str_cmp(const char *s1, const char *s2) {
    int diff = 0;
    while (*s1) {
        if (!*s2) return 1;
        diff = (unsigned char)*s1 - (unsigned char)*s2;
        if (diff) return diff;
        s1++;
        s2++;
    }
    return *s2 ? -1 : 0;
}