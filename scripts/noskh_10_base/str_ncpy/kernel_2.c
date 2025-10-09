void str_ncpy(char *dst, const char *src, int n) {
    if (!src || n <= 0) return;

    char *d = dst;
    const char *s = src;
    int count = 0;

    while (*s && count < n) {
        *d++ = *s++;
        count++;
    }
}