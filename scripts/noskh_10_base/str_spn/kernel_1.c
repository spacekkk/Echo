size_t strspn(const char *s, const char *accept) {
    size_t i = 0;
    while (s[i]) {
        const char *a = accept;
        while (*a) {
            if (s[i] == *a)
                break;
            a++;
        }
        if (*a == '\0')
            return i;
        i++;
    }
    return i;
}