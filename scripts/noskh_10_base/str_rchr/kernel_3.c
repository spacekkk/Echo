char *str_rchr(const char *s, int c) {
    char *result = NULL;
    char ch;

    while ((ch = *s) != '\0') {
        if (ch == (char)c) {
            result = (char *)s;
        }
        s++;
    }

    return result;
}