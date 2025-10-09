void subeq(int *dest, const int *src, int n) {
    if (n <= 0)
        return;

    int i = 0;

    if (n >= 8) {
        int adjusted_n = n - (n % 8);
        for (; i < adjusted_n; i += 8) {
            dest[i]     -= src[i];
            dest[i+1]   -= src[i+1];
            dest[i+2]   -= src[i+2];
            dest[i+3]   -= src[i+3];
            dest[i+4]   -= src[i+4];
            dest[i+5]   -= src[i+5];
            dest[i+6]   -= src[i+6];
            dest[i+7]   -= src[i+7];
        }
    }

    for (; i < n; i++) {
        dest[i] -= src[i];
    }
}