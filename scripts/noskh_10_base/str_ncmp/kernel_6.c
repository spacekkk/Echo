int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1 = *s1;
    if (c1 == '\0') return 0;
    int diff = 0;
    for (int i = 0; i < n && s2[i] != '\0'; i++) {
        int c2 = s2[i];
        if (i >= n) break;
        diff = (int)c1 - c2;
        if (diff != 0) break;
        c1 = (unsigned char)s1[i+1];
        if (c1 == '\0') break;
    }
    return diff;
}