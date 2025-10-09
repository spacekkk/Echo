void str_ncpy(char *dest, const char *src, int n) {
    while (*src != '\0' && n > 0) {
        *dest = *src;
        dest++;
        src++;
        n--;
    }
}