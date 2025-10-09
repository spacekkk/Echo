void *mem_cpy(void *dest, const void *src, size_t n) {
    unsigned char *d = dest;
    const unsigned char *s = src;

    if (n <= 0) {
        return dest;
    }

    if (n >= 8) {
        size_t alignment = n & ~3;
        size_t remainder = n & 3;

        while (alignment >= 4) {
            *d++ = *s++;
            *d++ = *s++;
            *d++ = *s++;
            *d++ = *s++;
            alignment -= 4;
        }

        while (remainder--) {
            *d++ = *s++;
        }
    } else {
        while (n--) {
            *d++ = *s++;
        }
    }

    return dest;
}