char *str_rchr(const char *s, int c) {
    const char *last = NULL;
    char ch;

    while ((ch = *s++) != '\0') {
        if (ch == (char)c) {
            last = s - 1;
        }
    }
    return (char *)last;
}