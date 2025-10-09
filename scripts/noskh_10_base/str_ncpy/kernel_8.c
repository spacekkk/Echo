void str_ncpy(char *dest, const char *src, int n) {
    if (n <= 0) return;
    int i = 0;
    while (src[i] && i < n) {
        dest[i] = src[i];
        i++;
    }
}