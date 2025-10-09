void convol(float *out, const float *in1, const float *in2, int n, int m) {
    if (n <= 0 || m <= 0) return;

    int limit = (m - 1) & ~1;
    for (int i = 0; i < n; ++i) {
        float sum = 0;
        int j = 0;
        if (m != 1) {
            while (j < limit) {
                sum += in1[i + j] * in2[j] + in1[i + j + 1] * in2[j + 1];
                j += 2;
            }
        }
        if (j < m) {
            sum += in1[i + j] * in2[j];
        }
        out[i] = sum;
    }
}