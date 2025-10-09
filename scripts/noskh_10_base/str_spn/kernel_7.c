size_t str_spn(const char *s1, const char *s2) {
    size_t count = 0;
    const char *p1 = s1;
    const char *p2;

    while (*p1) {
        for (p2 = s2; *p2; ++p2) {
            if (*p1 == *p2) {
                break;
            }
        }
        if (*p2 == '\0') {
            break;
        }
        ++count;
        ++p1;
    }

    return count;
}