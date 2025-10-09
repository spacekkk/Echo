size_t str_cspn(const char *s1, const char *s2) {
    size_t count = 0;
    while (*s1) {
        const char *temp = s2;
        while (*temp) {
            if (*s1 == *temp)
                return count;
            ++temp;
        }
        ++s1;
        ++count;
    }
    return count;
}