char* str_ncat(char* dest, const char* src, size_t n) {
    while (*dest != '\0') {
        dest++;
    }
    size_t i = 0;
    while (src[i] != '\0') {
        if (i >= n) {
            break;
        }
        *dest = src[i];
        dest++;
        i++;
    }
    *dest = '\0';
    return dest;
}