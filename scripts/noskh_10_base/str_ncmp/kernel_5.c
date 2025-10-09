int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1 = *s1;
    if (c1 == 0) {
        return 0;
    }
    int diff = 0;
    int i = 0;
    while (1) {
        unsigned char c2 = *(unsigned char *)(s2 + i);
        if (c2 == 0 || i >= n) {
            break;
        }
        diff = c1 - c2;
        diff = diff ? diff : 0;
        c1 = (unsigned char)*(s1 + i + 1);
        i++;
        if (c1 == 0) {
            break;
        }
    }
    return diff;
}