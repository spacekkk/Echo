void swap(int *a, int *b, int n) {
    if (n <= 0) return;

    int i;
    if (n < 8 || (a + n <= b) || (b + n <= a)) {
        for (i = 0; i < n; ++i) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    } else {
        long *la = (long *)a;
        long *lb = (long *)b;
        for (i = 0; i < n / 2; ++i) {
            long temp = la[i];
            la[i] = lb[i];
            lb[i] = temp;
        }
        if (n % 2 != 0) {
            int temp = a[i * 2];
            a[i * 2] = b[i * 2];
            b[i * 2] = temp;
        }
    }
}