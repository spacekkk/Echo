char *str_chr(char *s, int c) {
    while (*s) {
        if (*s == (char)c) {
            return s;
        }
        s++;
    }
    return NULL;
}