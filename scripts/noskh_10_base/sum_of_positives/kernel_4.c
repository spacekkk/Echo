void sum_of_positives(int *result, const int *array1, const int *array2, int n) {
    if (n <= 0) return;

    int i = 0, j = 0;
    if (n == 1) {
        int val1 = array1[i];
        if (val1 > 0) {
            int val2 = array2[i];
            int sum = val1;
            if (val1 > val2) sum += val2;
            result[j] = sum;
        }
        return;
    }

    int limit = n & -2;
    while (i < limit) {
        for (int k = 0; k < 2; ++k) {
            int val1 = array1[i];
            if (val1 > 0) {
                int val2 = array2[i];
                int sum = val1;
                if (val1 > val2) sum += val2;
                result[j] = sum;
                ++j;
            }
            ++i;
        }
    }

    if (i < n) {
        int val1 = array1[i];
        if (val1 > 0) {
            int val2 = array2[i];
            int sum = val1;
            if (val1 > val2) sum += val2;
            result[j] = sum;
        }
    }
}