int mem_cmp(const char *s1, const char *s2, int len) {
    if (len <= 0)
        return 0;

    int i = 0;
    for (; i < (len & ~1); i += 2) {
        int diff = ((unsigned char)s1[i] - (unsigned char)s2[i]);
        if (diff != 0)
            return diff;
        
        diff = ((unsigned char)s1[i+1] - (unsigned char)s2[i+1]);
        if (diff != 0)
            return diff;
    }

    if (i < len) {
        return ((unsigned char)s1[i] - (unsigned char)s2[i]);
    }
    
    return 0;
}