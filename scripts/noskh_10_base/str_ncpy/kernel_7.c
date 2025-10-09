void str_ncpy(char *dest, const char *src, int n) {
    char c;
    int i = 0;
    while (i < n && (c = src[i]) != '\0') {
        dest[i] = c;
        i++;
    }
}