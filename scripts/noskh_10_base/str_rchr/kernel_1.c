char *str_rchr(const char *str, char ch) {
    const char *last_occurrence = NULL;
    while (*str) {
        if (*str == ch) {
            last_occurrence = str;
        }
        str++;
    }
    return (char *)last_occurrence;
}