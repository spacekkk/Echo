int mem_cmp(const char *s1, const char *s2, int n) {
    if (n <= 0) return 0;
    int i;
    for (i = 0; i < n - 1; i += 2) {
        int diff = (unsigned char)s1[i] - (unsigned char)s2[i];
        if (diff != 0) return diff;
        diff = (unsigned char)s1[i + 1] - (unsigned char)s2[i + 1];
        if (diff != 0) return diff;
    }
    if (i < n) {
        return (unsigned char)s1[i] - (unsigned char)s2[i];
    }
    return 0;
}