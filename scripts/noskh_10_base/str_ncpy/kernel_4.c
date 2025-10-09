void str_ncpy(char *dest, const char *src, int n) {
    while (n > 0 && *src) {
        *dest++ = *src++;
        n--;
    }
}