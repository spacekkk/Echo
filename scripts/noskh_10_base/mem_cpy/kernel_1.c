void *mem_cpy(void *dest, const void *src, size_t n) {
    char *d = dest;
    const char *s = src;
    
    if (n <= 0) return dest;

    if (n >= 32) {
        size_t qwords = n / 8;
        size_t rem = n % 8;
        
        while (qwords--) {
            *(long *)d = *(long *)s;
            d += 8;
            s += 8;
        }

        n = rem;
    }

    for (size_t i = 0; i < n; i++) {
        d[i] = s[i];
    }

    return dest;
}