void *mem_set(void *dest, int val, size_t len) {
    unsigned char *ptr = dest;
    for (size_t i = 0; i < len; i++) {
        ptr[i] = (unsigned char)val;
    }
    return dest;
}