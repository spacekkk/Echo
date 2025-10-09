int str_cmp(const char *s1, const char *s2) {
    unsigned char c1, c2;
    int diff = 0;

    do {
        c1 = (unsigned char) *s1++;
        c2 = (unsigned char) *s2++;
        if (diff == 0)
            diff = (int)c1 - (int)c2;
    } while (c1 != '\0' && c2 != '\0');

    if (diff != 0) {
        return diff;
    }
    
    return 0;
}