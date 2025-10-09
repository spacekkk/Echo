void vneg(int *v, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i < n; i++) {
        v[i] = -v[i];
    }
}