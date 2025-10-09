void pluseq(int *dest, int *source, int count) {
    if (count <= 0) return;

    int i = 0;
    if (count >= 8 && ((dest + count) <= source || (source + count) <= dest)) {
        int workload = count / 8;
        int remaining = count % 8;
        for (int k = 0; k < workload; ++k) {
            dest[i] += source[i]; dest[i+1] += source[i+1];
            dest[i+2] += source[i+2]; dest[i+3] += source[i+3];
            dest[i+4] += source[i+4]; dest[i+5] += source[i+5];
            dest[i+6] += source[i+6]; dest[i+7] += source[i+7];
            i += 8;
        }
        for (int j = 0; j < remaining; ++j) {
            dest[i+j] += source[i+j];
        }
    } else {
        for (i = 0; i < count; ++i) {
            dest[i] += source[i];
        }
    }
}