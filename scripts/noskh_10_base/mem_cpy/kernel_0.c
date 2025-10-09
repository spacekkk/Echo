void mem_cpy(void *dst, const void *src, unsigned int n) {
    if (n <= 0) return;

    unsigned char *d = dst;
    const unsigned char *s = src;
    unsigned int remainder = n % 8;
    unsigned int limit = n - remainder;

    for (unsigned int i = 0; i < limit; i += 8) {
        *(unsigned long *)(d + i) = *(unsigned long *)(s + i);
    }

    for (unsigned int i = limit; i < n; ++i) {
        d[i] = s[i];
    }
}