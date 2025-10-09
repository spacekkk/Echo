int eq(int* a, int* b, int len) {
    if (len <= 0) {
        return 1;
    }

    int aligned_len = len & ~7;
    int i = 0;

    for (; i < aligned_len; i += 8) {
        if (a[i] != b[i] || a[i+1] != b[i+1] || a[i+2] != b[i+2] || a[i+3] != b[i+3] ||
            a[i+4] != b[i+4] || a[i+5] != b[i+5] || a[i+6] != b[i+6] || a[i+7] != b[i+7]) {
            return 0;
        }
    }

    for (; i < len; i++) {
        if (a[i] != b[i]) {
            return 0;
        }
    }

    return 1;
}