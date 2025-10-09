char *str_ncat(char *dest, const char *src, size_t n) {
    while (*dest != '\0') {
        dest++;
    }
    size_t i = 0;
    while ((src[i] != '\0') && (i < n)) {
        dest[i] = src[i];
        i++;
    }
    dest[i] = '\0';
    return dest;
}