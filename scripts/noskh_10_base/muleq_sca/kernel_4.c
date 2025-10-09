void muleq_sca(int32_t *arr, int32_t scalar, int32_t len) {
    if (len <= 0) return;
    int32_t i = 0;
    if (len >= 8) {
        int32_t aligned_len = len & ~7;
        for (; i < aligned_len; i += 8) {
            arr[i] *= scalar;
            arr[i + 1] *= scalar;
            arr[i + 2] *= scalar;
            arr[i + 3] *= scalar;
            arr[i + 4] *= scalar;
            arr[i + 5] *= scalar;
            arr[i + 6] *= scalar;
            arr[i + 7] *= scalar;
        }
    }
    for (; i < len; ++i) {
        arr[i] *= scalar;
    }
}