void swap(int *a, int *b, int n) {
    if (n <= 0) return;
    
    int temp;
    int i = 0;
    
    if (n >= 8 && ((a + n) <= b || (b + n) <= a)) {
        int limit = n / 8;
        for (int j = 0; j < limit; ++j) {
            for (int k = 0; k < 8; ++k, ++i) {
                temp = a[i];
                a[i] = b[i];
                b[i] = temp;
            }
        }
        n %= 8;
    }
    
    for (; i < n; ++i) {
        temp = a[i];
        a[i] = b[i];
        b[i] = temp;
    }
}