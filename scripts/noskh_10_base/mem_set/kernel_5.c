void *mem_set(void *s, int c, size_t n) {
    if (n <= 0)
        return s;
    unsigned char uc = (unsigned char)c;
    unsigned char *p = (unsigned char *)s;
    while (n-- > 0)
        *p++ = uc;
    return s;
}