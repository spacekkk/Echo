void replace_last(int *array, int n) {
    if (n <= 0) return;
    int last_value = array[n - 1];
    int i = 0;

    if (n < 8) {
        for(i = 0; i < n; i++) {
            array[i] = last_value;
        }
        return;
    }

    for (i = 0; i < (n & ~7); i++) {
        array[i] = last_value;
    }

    for (; i < n; i++) {
        array[i] = last_value;
    }
}