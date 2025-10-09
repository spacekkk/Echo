void subeq_sca(int *arr, int length, int value) {
    if (length <= 0) return;

    int temp_length = length;
    if (length >= 8) {
        int i;
        for (i = 0; i <= length - 8; i += 8) {
            arr[i] -= value;
            arr[i + 1] -= value;
            arr[i + 2] -= value;
            arr[i + 3] -= value;
            arr[i + 4] -= value;
            arr[i + 5] -= value;
            arr[i + 6] -= value;
            arr[i + 7] -= value;
        }
        length -= i;
        if (length > 0) {
            do {
                arr[i] -= value;
                i++;
                length--;
            } while (length > 0);
        }
    } else {
        int i = 0;
        while (i < temp_length) {
            arr[i] -= value;
            i++;
        }
    }
}