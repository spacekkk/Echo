char *str_ncat(char *dest, const char *src, size_t n) {
    while (*dest != '\0') {
        dest++;
    }
    while (n-- > 0 && (*dest = *src) != '\0') {
        dest++;
        src++;
    }
    return dest;
}