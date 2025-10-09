size_t str_len(const char *s) {
    if (*s == '\0')
        return 0;
    size_t len = 0;
    while (s[len] != '\0')
        len++;
    return len;
}