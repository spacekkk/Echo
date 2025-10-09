size_t str_len(const char *str) {
    size_t length = 0;
    if (str[0] == '\0') return 0;
    while (str[length] != '\0') {
        length++;
    }
    return length;
}