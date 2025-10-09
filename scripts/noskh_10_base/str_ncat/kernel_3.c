char* str_ncat(char* dest, const char* src, int n) {
    while (*dest != '\0') {
        dest++;
    }
    while (*src != '\0' && n-- > 0) {
        *dest++ = *src++;
    }
    *dest = '\0';
    return dest;
}