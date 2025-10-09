float mean(float *arr, int len) {
    if (len <= 0)
        return 0.0;

    int i = 0;
    float sum = 0.0;

    int len8 = len & ~7; // Sets len8 to a multiple of 8 not greater than len
    for (; i < len8; i += 8) {
        sum += arr[i];
        sum += arr[i + 1];
        sum += arr[i + 2];
        sum += arr[i + 3];
        sum += arr[i + 4];
        sum += arr[i + 5];
        sum += arr[i + 6];
        sum += arr[i + 7];
    }

    for (; i < len; ++i) {
        sum += arr[i];
    }

    return sum / len;
}