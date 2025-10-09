int str_cmp(const char *s1, const char *s2) {
    unsigned char c1, c2;
    while ((c1 = (unsigned char)*s1++) != 0) {
        if ((c2 = (unsigned char)*s2++) == 0 || c1 != c2) {
            return c1 - c2;
        }
    }
    return -(*s2);
}