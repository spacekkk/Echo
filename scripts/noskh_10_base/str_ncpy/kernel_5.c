void str_ncpy(char *dst, const char *src, int n) {
    int i = 0;
    while (n > 0 && src[i] != '\0') {
        dst[i] = src[i];
        i++;
        n--;
    }
}