void *mem_cpy(void *dest, const void *src, size_t n) {
    if (n <= 0) return dest;
    
    unsigned char *d = dest;
    const unsigned char *s = src;
    
    if (((dest <= src && src < (dest + n)) || (src <= dest && dest < (src + n)))) {
        while (n--) {
            *d++ = *s++;
        }
        return dest;
    }

    size_t alignment = ((uintptr_t)dest | (uintptr_t)src) & 3;
    
    while (n && alignment && ((uintptr_t)d & (alignment - 1)) != 0) {
        *d++ = *s++;
        n--;
    }
    
    size_t blocks = n / 8;
    if (blocks) {
        while (blocks--) {
            *(unsigned long *)d = *(unsigned long *)s;
            d += 8;
            s += 8;
        }
        n &= 7;
    }

    while (n--) {
        *d++ = *s++;
    }
    
    return dest;
}