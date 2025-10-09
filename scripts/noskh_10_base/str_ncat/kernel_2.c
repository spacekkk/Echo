char* str_ncat(char* dest, const char* src, size_t n) {
    while (*dest) {
        dest++;
    }
    size_t i = 0;
    while (i < n && src[i] != '\0') {
        dest[i] = src[i];
        i++;
    }
    dest[i] = '\0';
    return dest;
}