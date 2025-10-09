char *str_rchr(char *s, char c) {
    char *result = NULL;
    while (*s != '\0') {
        if (*s == c) {
            result = s;
        }
        s++;
    }
    return result;
}