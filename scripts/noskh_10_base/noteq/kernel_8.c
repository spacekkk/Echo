int noteq(const int *a, const int *b, int n) {
    if (n <= 0) return 0;
    
    int i = 0;
    while (i <= n - 8) {
        for (int j = 0; j < 8; ++j)
            if (a[i + j] != b[i + j]) return 1;
        i += 8;
    }
    
    while (i < n) {
        if (a[i] != b[i]) return 1;
        ++i;
    }

    return 0;
}