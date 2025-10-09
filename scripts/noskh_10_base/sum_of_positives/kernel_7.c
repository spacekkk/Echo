void sum_of_positives(int *array1, int *array2, int *result, int n) {
    if (n <= 0) return;

    for (int i = 0, j = 0; i < n; ++i) {
        int val1 = array1[i];
        if (val1 > 0) {
            int val2 = array2[i];
            int sum = val1 + ((val1 > val2) ? val1 : val2);
            result[j++] = sum;
        }
    }
}