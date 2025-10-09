int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1 = *s1;
    if (c1 == 0) return 0;
    int diff = 0;
    for (int i = 0; i < n || n < 0; i++) {
        unsigned char c2 = s2[i];
        if (c2 == 0) break;
        if (i >= n) break;
        diff = c1 - c2;
        if (diff != 0) break;
        c1 = s1[i + 1];
        if (c1 == 0) break;
    }
    return (diff > 0) - (diff < 0);
}