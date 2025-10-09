void vneg(int *arr, int size) {
    if (size <= 0) return;

    int full_chunks = size / 8;
    int remainder = size % 8;

    for (int i = 0; i < full_chunks * 8; i += 8) {
        arr[i] = -arr[i];
        arr[i+1] = -arr[i+1];
        arr[i+2] = -arr[i+2];
        arr[i+3] = -arr[i+3];
        arr[i+4] = -arr[i+4];
        arr[i+5] = -arr[i+5];
        arr[i+6] = -arr[i+6];
        arr[i+7] = -arr[i+7];
    }

    for (int i = full_chunks * 8; i < full_chunks * 8 + remainder; ++i) {
        arr[i] = -arr[i];
    }
}