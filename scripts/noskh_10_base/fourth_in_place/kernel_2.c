void fourth_in_place(int *arr, int n) {
    if (n <= 0) return;

    int limit = n, i = 0;

    for (i = 0; i < (limit & ~7); i += 8) {
        for (int j = 0; j < 8; j++) {
            int x = arr[i + j];
            x *= x; // square
            x *= x; // fourth power
            arr[i + j] = x;
        }
    }

    for (; i < limit; i++) {
        int x = arr[i];
        x *= x; // square
        x *= x; // fourth power
        arr[i] = x;
    }
}