void sort(int *arr, int length) {
    if (length < 2)
        return;

    int last = length - 1;
    int j = 1;

    if (length == 2) {
        if (arr[0] > arr[1]) {
            int temp = arr[0];
            arr[0] = arr[1];
            arr[1] = temp;
        }
        return;
    }

    for (int i = 0; i < last; i += 2) {
        int temp = arr[j];
        int k = j;

        while (k > 0 && arr[k - 1] > temp) {
            arr[k] = arr[k - 1];
            k--;
        }

        arr[k] = temp;
        j += 2;
    }

    for (int i = 1; i < length - 2; i++) {
        int temp = arr[i];
        int k = i;

        while (k > 0 && arr[k - 1] > temp) {
            arr[k] = arr[k - 1];
            k--;
        }

        arr[k] = temp;
    }
}