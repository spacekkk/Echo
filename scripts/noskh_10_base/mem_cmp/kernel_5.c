int mem_cmp(const unsigned char *a, const unsigned char *b, int len) {
    if (len <= 0) return 0;
    int result = 0;
    int i = 0;

    for (; i < len - 1; i += 2) {
        if ((result = a[i] - b[i]) != 0)
            return result;
        if ((result = a[i + 1] - b[i + 1]) != 0)
            return result;
    }

    if (i < len) {
        result = a[i] - b[i];
    }

    return result;
}