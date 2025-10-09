void fourth_in_place(int *arr, int n) {
    if (n <= 0) return;
    int count = (n >= 8) ? (n & -8) : 0;
    long groups = count / 8;
    long i;

    for (i = 0; i < groups; ++i) {
        int *ptr = arr + i * 8;
        ptr[0] *= ptr[0] * ptr[0];
        ptr[1] *= ptr[1] * ptr[1];
        ptr[2] *= ptr[2] * ptr[2];
        ptr[3] *= ptr[3] * ptr[3];
        ptr[4] *= ptr[4] * ptr[4];
        ptr[5] *= ptr[5] * ptr[5];
        ptr[6] *= ptr[6] * ptr[6];
        ptr[7] *= ptr[7] * ptr[7];
    }

    for (i = count; i < n; ++i) {
        arr[i] *= arr[i] * arr[i];
    }
}