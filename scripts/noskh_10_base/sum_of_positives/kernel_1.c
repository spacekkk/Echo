void sum_of_positives(int* arr1, int* arr2, int* result, int n) {
    if (n <= 0) return;

    if (n == 1) {
        if (arr1[0] > 0) {
            result[0] = arr1[0] > arr2[0] ? arr1[0] + arr1[0] : arr1[0] + arr2[0];
        }
        return;
    }
    
    for (int i = 0, j = 0; i < n - 1; i += 2) {
        if (arr1[i] > 0) {
            result[j] = arr1[i] > arr2[i] ? arr1[i] + arr1[i] : arr1[i] + arr2[i];
            j++;
        }
        if (arr1[i + 1] > 0) {
            result[j] = arr1[i + 1] > arr2[i + 1] ? arr1[i + 1] + arr1[i + 1] : arr1[i + 1] + arr2[i + 1];
            j++;
        }
    }

    if (n % 2 != 0 && arr1[n - 1] > 0) {
        result[n / 2] = arr1[n - 1] > arr2[n - 1] ? arr1[n - 1] + arr1[n - 1] : arr1[n - 1] + arr2[n - 1];
    }
}