size_t str_len(const char *s) {
    size_t length = 0;
    if (*s == '\0') {
        return length;
    }
    while (s[length] != '\0') {
        length++;
    }
    return length;
}