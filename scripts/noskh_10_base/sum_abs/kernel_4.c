int sum_abs(int *arr, int n) {
    if (n <= 0)
        return 0;

    int sum = 0;

    long i;
    for (i = 0; i < n/8*8; i += 8) {
        sum += abs(arr[i]);
        sum += abs(arr[i+1]);
        sum += abs(arr[i+2]);
        sum += abs(arr[i+3]);
        sum += abs(arr[i+4]);
        sum += abs(arr[i+5]);
        sum += abs(arr[i+6]);
        sum += abs(arr[i+7]);
    }

    for (; i < n; i++) {
        sum += abs(arr[i]);
    }

    return sum;
}