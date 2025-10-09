size_t str_len(const char *str) {
    size_t len = 0;
    if (*str == '\0') return 0;
    while (str[len] != '\0') {
        len++;
    }
    return len;
}