void multiply_evens(int *output, int *arr1, int *arr2, int n) {
    if (n <= 0) return;
    int i = 0;
    int result;
    if (n == 1) {
        int diff = arr1[0] - arr2[0];
        if (diff % 2 == 0) {
            result = (*arr2) * diff;
            output[0] = result;
        }
        return;
    }
    int limit = n & -2;
    while (1) {
        int diff1 = arr1[i] - arr2[i];
        if (diff1 % 2 != 0) {
            int diff2 = arr1[i + 1] - arr2[i + 1];
            if (diff2 % 2 != 0) {
                i += 2;
                if (i == limit) {
                    int diff_last = arr1[i] - arr2[i];
                    if (diff_last % 2 == 0) {
                        result = (*arr2) * diff_last;
                        output[0] = result;
                    }
                    return;
                }
                continue;
            } else {
                result = (*arr2) * diff2;
                output[0] = result;
            }
        } else {
            result = (*arr2) * diff1;
            output[0] = result;
            int diff2 = arr1[i + 1] - arr2[i + 1];
            if (diff2 % 2 == 0) {
                result = (*arr2) * diff2;
                output[0] = result;
            }
        }
        i += 2;
    }
}