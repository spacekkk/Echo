char* str_rchr(char* s, char c) {
    char* result = NULL;
    while (*s) {
        if (*s == c) {
            result = s;
        }
        s++;
    }
    return result;
}