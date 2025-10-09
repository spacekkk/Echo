size_t str_spn(const char *s1, const char *s2) {
    size_t count = 0;
    const char *p1 = s1;
    const char *p2;
    char c1, c2;

    while ((c1 = *p1) != '\0') {
        p2 = s2;
        while ((c2 = *p2) != '\0') {
            if (c1 == c2) {
                break;
            }
            p2++;
        }
        if (c2 == '\0') {
            break;
        }
        count++;
        p1++;
    }
    
    return count;
}