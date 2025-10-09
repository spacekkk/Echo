void sort(int *arr, int length) {
    if (length < 2) return;

    int i = 1;
    if (length == 2) {
        while (length > 1) {
            length -= 1;
            int limit = i;
            for (int j = limit - 2; j >= 0 && arr[j + 1] < arr[j]; --j) {
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
            i += 1;
        }
        return;
    }

    int even_length = length - 1;
    if (even_length % 2 != 0) {
        even_length -= 1;
    }

    int offset = 0;
    for (int m = 1; m <= even_length; m += 2) {
        int value = arr[m];
        int n = offset;
        while (n > 0 && arr[n - 1] > value) {
            arr[n] = arr[n - 1];
            n--;
        }
        arr[n] = value;
        offset = m + 1;
    }

    for (int k = offset + 1; k < length; k += 2) {
        int value = arr[k];
        int l = k;
        while (l > offset && arr[l - 1] > value) {
            arr[l] = arr[l - 1];
            l--;
        }
        arr[l] = value;
    }
}