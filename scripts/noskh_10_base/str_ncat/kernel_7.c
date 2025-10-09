char *str_ncat(char *dest, const char *src, int n) {
    while (*dest != '\0') {
        dest++;
    }
    int i = 0;
    while (i < n && src[i] != '\0') {
        dest[i] = src[i];
        i++;
    }
    dest[i] = '\0';
    return dest;
}