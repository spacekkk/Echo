int str_cmp(const char *s1, const char *s2) {
    unsigned char c1, c2;
    int result = 0; 

    c1 = *s1;
    if (c1 == '\0') {
        return 0;
    }

    while (1) {
        c2 = *s2;
        if (c2 == '\0') {
            break;
        }

        int diff = (int)c1 - (int)c2;
        if (result == 0) {
            result = diff;
        }

        c1 = *(++s1);
        if (c1 == '\0') {
            break;
        }

        s2++;
    }

    if (result == 0 && c1 == '\0') {
        return 0;
    } else {
        return result <= 0 ? result : -result;
    }
}