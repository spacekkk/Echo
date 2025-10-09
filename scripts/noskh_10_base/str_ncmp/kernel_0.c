int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1, c2;
    int result = 0;
    for (int i = 0; i < n; i++) {
        c1 = s1[i];
        c2 = s2[i];
        if (!c1 || c1 != c2) {
            result = (int)c1 - (int)c2;
            break;
        }
    }
    return result;
}