char *str_rchr(const char *str, char ch) {
    const char *result = NULL;
    while (*str) {
        if (*str == ch) {
            result = str;
        }
        str++;
    }
    return (char *)result;
}