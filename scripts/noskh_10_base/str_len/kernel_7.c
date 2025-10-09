size_t str_len(const char *s) {
    size_t len = 0;
    if (*s == '\0') return len;
    while (s[len] != '\0') {
        len++;
    }
    return len;
}