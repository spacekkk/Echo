void str_cat(char *dest, const char *src) {
    while (*dest)
        dest++;
    while ((*dest++ = *src++));
}