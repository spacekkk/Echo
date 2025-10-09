int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1, c2;
    int result = 0;

    while (n--) {
        c1 = (unsigned char)*s1++;
        c2 = (unsigned char)*s2++;
        if (c1 == '\0' || c1 != c2) {
            result = (int)c1 - (int)c2;
            break;
        }
    }

    return result;
}