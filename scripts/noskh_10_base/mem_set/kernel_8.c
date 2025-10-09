void *mem_set(void *buffer, int value, size_t count) {
    if (count <= 0) 
        return buffer;

    unsigned char *ptr = buffer;
    unsigned char byte = (unsigned char)value;
    
    for (size_t i = 0; i < count; i++) {
        *ptr++ = byte;
    }

    return buffer;
}