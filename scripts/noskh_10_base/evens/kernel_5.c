void evens(int *array_in, int *array_out, int n) {
    int i = 0;
    int j = 0;

    if (n <= 0) return;

    if (n == 1) {
        if (!(array_in[0] & 1)) {
            array_out[j++] = array_in[0];
        }
        return;
    }

    for (i = 0; i < n - 1; i += 2) {
        if (!(array_in[i] & 1)) {
            array_out[j++] = array_in[i];
        }
        if (!(array_in[i + 1] & 1)) {
            array_out[j++] = array_in[i + 1];
        }
    }

    if ((n & 1) && !(array_in[n - 1] & 1)) {
        array_out[j++] = array_in[n - 1];
    }
}