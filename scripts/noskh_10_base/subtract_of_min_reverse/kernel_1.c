void subtract_of_min_reverse(int *a, int *b, int *c, int n) {
    int i;
    if (n <= 0) return;

    int m = (n / 2) * 2;
    for (i = 0; i < m; i += 2) {
        int a1 = a[i];
        int a2 = a[i + 1];
        int b1 = b[n - 1 - i];
        int b2 = b[n - 2 - i];

        int min1 = (a1 < b1) ? a1 : b1;
        int min2 = (a2 < b2) ? a2 : b2;

        c[i] = a1 - min1;
        c[i + 1] = a2 - min2;
    }

    if (n % 2 != 0) {
        int a_last = a[n - 1];
        int b_last = b[0];
        c[n - 1] = a_last - ((a_last < b_last) ? a_last : b_last);
    }
}