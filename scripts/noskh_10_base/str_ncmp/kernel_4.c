int str_ncmp(const char *s1, const char *s2, int n) {
    if (*s1 == '\0') return 0;
    
    int result = 0;
    for (int i = 0; i < n; i++) {
        unsigned char c1 = s1[i];
        unsigned char c2 = (unsigned char)s2[i];
        
        if (c2 == '\0' || i >= n) break;
        
        int diff = (int)c1 - (int)c2;
        if (result == 0) result = diff;
        
        if (c1 == '\0') break;
    }
    
    if (result < 0) return -1;
    if (result > 0) return 1;
    return 0;
}