void evens(int *source, int *dest, int length) {
    if (length <= 0) return;
    int count = 0;
    for (int i = 0; i < length - 1; i += 2) {
        if (source[i] % 2 == 0) {
            dest[count++] = source[i];
        }
        if (source[i + 1] % 2 == 0) {
            dest[count++] = source[i + 1];
        }
    }
    if (length % 2 != 0 && source[length - 1] % 2 == 0) {
        dest[count++] = source[length - 1];
    }
}