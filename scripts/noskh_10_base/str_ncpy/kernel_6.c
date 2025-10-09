char* str_ncpy(char* dest, const char* src, int n) {
    while (*src && n > 0) {
        *dest = *src;
        src++;
        dest++;
        n--;
    }
    return dest;
}