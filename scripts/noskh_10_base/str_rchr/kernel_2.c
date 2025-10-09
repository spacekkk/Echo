char *str_rchr(const char *s, int c) {
    char *last = NULL;
    while (*s) {
        if (*s == (char)c) {
            last = (char *)s;
        }
        s++;
    }
    return last;
}