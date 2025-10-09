void* mem_set(void* dest, int c, size_t n) {
    if (n <= 0) return dest;
    unsigned char* ptr = (unsigned char*)dest;
    unsigned char value = (unsigned char)c;
    while (n--) {
        *ptr++ = value;
    }
    return dest;
}