int str_ncmp(const char *s1, const char *s2, size_t n) {
    unsigned char c1, c2;
    int diff = 0;

    while ((c1 = (unsigned char)*s1++) != '\0') {
        if ((c2 = (unsigned char)*s2++) == '\0' || n-- == 0) break;
        diff = c1 - c2;
        if (diff != 0) break;
    }

    return diff == 0 ? 0 : (diff < 0 ? -1 : 1);
}