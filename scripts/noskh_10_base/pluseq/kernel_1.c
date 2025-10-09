void pluseq(int *dest, const int *src, int len) {
    if (len <= 0) return;

    int i;
    for (i = 0; i < len; ++i) {
        dest[i] += src[i];
    }
}