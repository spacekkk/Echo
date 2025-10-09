void muleq_sca(int *array, int scalar, int count) {
    if (count <= 0) return;
    int n = count;
    long long q;
    if (n >= 8) {
        q = n & ~7;
        for (long long i = 0; i < q; i += 8) {
            array[i] *= scalar;
            array[i+1] *= scalar;
            array[i+2] *= scalar;
            array[i+3] *= scalar;
            array[i+4] *= scalar;
            array[i+5] *= scalar;
            array[i+6] *= scalar;
            array[i+7] *= scalar;
        }
        n = count & 7;
    }
    for (int i = count - n; i < count; ++i) {
        array[i] *= scalar;
    }
}