void swap(int *a, int *b, int n) {
    if (n <= 0) return;
    if (a + n <= b || b + n <= a) {
        for (int i = 0; i < n; i++) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    } else {
        int i = 0;
        for (; i + 7 < n; i += 8) {
            int t0 = a[i];
            int t1 = a[i+1];
            int t2 = a[i+2];
            int t3 = a[i+3];
            int t4 = a[i+4];
            int t5 = a[i+5];
            int t6 = a[i+6];
            int t7 = a[i+7];
            int u0 = b[i];
            int u1 = b[i+1];
            int u2 = b[i+2];
            int u3 = b[i+3];
            int u4 = b[i+4];
            int u5 = b[i+5];
            int u6 = b[i+6];
            int u7 = b[i+7];
            a[i] = u0;
            a[i+1] = u1;
            a[i+2] = u2;
            a[i+3] = u3;
            a[i+4] = u4;
            a[i+5] = u5;
            a[i+6] = u6;
            a[i+7] = u7;
            b[i] = t0;
            b[i+1] = t1;
            b[i+2] = t2;
            b[i+3] = t3;
            b[i+4] = t4;
            b[i+5] = t5;
            b[i+6] = t6;
            b[i+7] = t7;
        }
        for (; i < n; i++) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    }
}