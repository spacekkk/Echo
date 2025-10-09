char *str_chr(char *str, char ch) {
    while (*str) {
        if (*str == ch) {
            return str;
        }
        str++;
    }
    return NULL;
}