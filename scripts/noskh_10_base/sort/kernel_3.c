void sort(int* arr, int n) {
    if (n < 2) return;

    int lastIndex = n - 1;

    for (int i = 1; i < n; i++) {
        if (n == 2) {
            if (lastIndex % 2 != 0) {
                int temp = arr[lastIndex];
                while (i > 1) {
                    int val = arr[i - 2];
                    if (val <= temp) break;
                    arr[i - 1] = val;
                    arr[i - 2] = temp;
                    i--;
                }
            }
            break;
        }

        int limit = lastIndex & ~1;
        for (int j = 1; j < limit; j += 2) {
            int temp = arr[j];
            int index = j;
            while (index > 0) {
                int prevVal = arr[index - 1];
                if (prevVal <= temp) break;
                arr[index + 1] = prevVal;
                arr[index - 1] = temp;
                index--;
            }
        }

        for (int k = 0; k < limit; k += 2) {
            int temp = arr[k + 2];
            int index = k;
            while (index > 0) {
                int prevVal = arr[index + 1];
                if (prevVal <= temp) break;
                arr[index + 3] = prevVal;
                arr[index + 1] = temp;
                index--;
            }
        }
    }
}