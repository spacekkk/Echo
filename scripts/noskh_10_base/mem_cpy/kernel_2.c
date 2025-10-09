void *mem_cpy(void *dest, const void *src, size_t n) {
    char *d = dest;
    const char *s = src;

    if (n <= 0)
        return dest;

    size_t left = n % 8;
    size_t chunk_size = n - left;

    if (((uintptr_t)d + n <= (uintptr_t)s || (uintptr_t)s + n <= (uintptr_t)d) && n >= 32) {
        while (chunk_size >= 128) {
            __builtin_memcpy(d, s, 128);
            s += 128;
            d += 128;
            chunk_size -= 128;
        }

        while (chunk_size >= 32) {
            __builtin_memcpy(d, s, 32);
            s += 32;
            d += 32;
            chunk_size -= 32;
        }
    }

    while (chunk_size >= 8) {
        *(uint64_t *)d = *(uint64_t *)s;
        s += 8;
        d += 8;
        chunk_size -= 8;
    }

    while (left--) {
        *d++ = *s++;
    }

    return dest;
}