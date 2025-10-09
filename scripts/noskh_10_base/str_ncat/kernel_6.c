char *str_ncat(char *dest, const char *src, size_t n) {
    while (*dest != '\0') {
        dest++;
    }
    for (size_t i = 0; i < n && src[i] != '\0'; i++) {
        *dest = src[i];
        dest++;
    }
    *dest = '\0';
    return dest;
}