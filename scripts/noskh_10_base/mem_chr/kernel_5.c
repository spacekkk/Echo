void* mem_chr(const void* ptr, int c, size_t n) {
    const unsigned char* p = ptr;
    unsigned char uc = c;

    for (size_t i = 0; i < n; ++i) {
        if (p[i] == uc) {
            return (void*)(p + i);
        }
    }
    return NULL;
}