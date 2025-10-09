size_t str_len(const char *s) {
    if (*s == '\0')
        return 0;
    size_t length = 0;
    while (s[length] != '\0') {
        length++;
    }
    return length;
}