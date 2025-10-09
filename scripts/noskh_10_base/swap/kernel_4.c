void swap(int *a, int *b, int n) {
    if (n <= 0) return;

    if (n >= 8 && (a + n <= b || b + n <= a)) {
        int i;
        for (i = 0; i <= n - 8; i += 8) {
            int tmp0 = a[i];
            int tmp1 = a[i + 1];
            int tmp2 = a[i + 2];
            int tmp3 = a[i + 3];
            int tmp4 = a[i + 4];
            int tmp5 = a[i + 5];
            int tmp6 = a[i + 6];
            int tmp7 = a[i + 7];

            a[i] = b[i];
            a[i + 1] = b[i + 1];
            a[i + 2] = b[i + 2];
            a[i + 3] = b[i + 3];
            a[i + 4] = b[i + 4];
            a[i + 5] = b[i + 5];
            a[i + 6] = b[i + 6];
            a[i + 7] = b[i + 7];

            b[i] = tmp0;
            b[i + 1] = tmp1;
            b[i + 2] = tmp2;
            b[i + 3] = tmp3;
            b[i + 4] = tmp4;
            b[i + 5] = tmp5;
            b[i + 6] = tmp6;
            b[i + 7] = tmp7;
        }

        if (i < n) {
            for (; i < n; ++i) {
                int temp = a[i];
                a[i] = b[i];
                b[i] = temp;
            }
        }

        return;
    }

    for (int i = 0; i < n; ++i) {
        int temp = a[i];
        a[i] = b[i];
        b[i] = temp;
    }
}