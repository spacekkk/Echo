void *mem_set(void *s, int c, size_t n) {
    if (n <= 0) {
        return s;
    }
    unsigned char *ptr = s;
    while (n--) {
        *ptr++ = (unsigned char)c;
    }
    return s;
}