void *mem_set(void *dest, int val, size_t len) {
    if (len <= 0) return dest;
    
    unsigned char *ptr = (unsigned char *)dest;
    unsigned char byte_val = (unsigned char)val;
    
    while (len > 0) {
        *ptr++ = byte_val;
        len--;
    }
    
    return dest;
}