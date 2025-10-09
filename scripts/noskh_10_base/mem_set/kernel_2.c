void mem_set(void *dest, int value, size_t count) {
    if (count <= 0)
        return;
    unsigned char val = (unsigned char)value;
    unsigned char *d = (unsigned char *)dest;
    while (count > 0) {
        *d++ = val;
        count--;
    }
}