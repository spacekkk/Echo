void str_ncpy(char *dest, const char *src, int count) {
    int i = 0;
    
    while (src[i] != '\0' && i < count) {
        dest[i] = src[i];
        i++;
    }
}