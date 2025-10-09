char *str_ncat(char *dest, const char *src, size_t n) {
    while (*dest) dest++;
    while (n-- && (*dest++ = *src++));
    return dest;
}