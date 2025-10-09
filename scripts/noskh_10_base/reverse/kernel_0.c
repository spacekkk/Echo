void reverse(int *arr, int n) {
    if (n < 2) return;

    int half = n / 2;
    int c = 0, d;
    int temp;

    while (c < half - half % 2) {
        temp = arr[c];
        arr[c] = arr[n - 1 - c];
        arr[n - 1 - c] = temp;

        temp = arr[c + 1];
        arr[c + 1] = arr[n - 2 - c];
        arr[n - 2 - c] = temp;

        c += 2;
    }

    if (n % 2 == 1) {
        temp = arr[half];
        arr[half] = arr[n - 1 - half];
        arr[n - 1 - half] = temp;
    }
}