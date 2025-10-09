void* mem_set(void* ptr, int value, size_t num) {
    if (num <= 0) return ptr;
    
    unsigned char* p = (unsigned char*) ptr;
    unsigned char val = (unsigned char) value;

    while (num--) {
        *p++ = val;
    }
    
    return ptr;
}