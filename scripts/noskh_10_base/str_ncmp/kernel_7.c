int str_ncmp(const char *s1, const char *s2, int n) {
    unsigned char c1, c2;
    int result = 0;
    
    if (!*s1)
        return 0;

    for (int i = 0; i < n; i++) {
        c1 = (unsigned char)*s1++;
        c2 = (unsigned char)*s2++;
        
        if (!c1 || !c2)
            break;
        
        if (c1 != c2) {
            if (!result) {
                result = c1 - c2;
            }
        }
    }
    
    if (result > 0)
        return 1;
    else if (result < 0)
        return -1;

    return 0;
}