char* str_cat(char* dest, const char* src) {
    while (*dest != '\0') {
        dest++;
    }
    do {
        *dest = *src;
        dest++;
        src++;
    } while (*src != '\0');
    *dest = '\0';
    return dest;
}