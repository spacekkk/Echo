void mem_move(void *dest, const void *src, size_t n) {
    unsigned char *d = dest;
    const unsigned char *s = src;
    
    if (s < d && s + n > d) {
        unsigned long int i = n;
        if (i) {
            d += i;
            s += i;
            while (i--) {
                *--d = *--s;
            }
        }
    } else {
        while (n--) {
            *d++ = *s++;
        }
    }
}