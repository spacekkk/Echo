void *mem_set(void *s, int c, size_t n) {
    if (n <= 0) return s;
    unsigned char *p = s;
    while (n--) {
        *p++ = (unsigned char)c;
    }
    return s;
}