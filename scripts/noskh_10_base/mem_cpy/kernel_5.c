void mem_cpy(void *dest, const void *src, size_t n) {
    if (n <= 0) return;

    size_t i = 0;
    unsigned char *d = dest;
    const unsigned char *s = src;

    while (i < (n & ~3)) {
        d[i] = s[i];
        d[i + 1] = s[i + 1];
        d[i + 2] = s[i + 2];
        d[i + 3] = s[i + 3];
        i += 4;
    }

    while (i < n) {
        d[i] = s[i];
        i++;
    }
}