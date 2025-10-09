int str_ncmp(const char* s1, const char* s2, int n) {
    const unsigned char* p1 = (const unsigned char*)s1;
    const unsigned char* p2 = (const unsigned char*)s2;
    int result = 0;
    if (*p1 != '\0') {
        while (n > 0 && (result = *p1 - *p2) == 0 && *p1 != '\0' && *p2 != '\0') {
            p1++;
            p2++;
            n--;
        }
        if (n > 0) {
            result = *p1 - *p2;
        }
    }
    return result;
}