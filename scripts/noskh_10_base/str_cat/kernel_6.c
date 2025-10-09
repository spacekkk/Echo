void str_cat(char *dest, const char *src) {
    while (*dest) {
        dest++;
    }
    while ((*dest = *src) != '\0') {
        dest++;
        src++;
    }
}