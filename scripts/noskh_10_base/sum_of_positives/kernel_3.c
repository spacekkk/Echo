void sum_of_positives(int* arr1, int* arr2, int* result, int len) {
    if (len <= 0) return;
    if (len == 1) {
        if (arr1[0] > 0) {
            result[0] = arr1[0] < arr2[0] ? arr2[0] + arr1[0] : arr1[0] + arr1[0];
        }
        return;
    }
    int rIdx = 0;
    int limit = len & -2;
    for (int i = 0; i < limit; i += 2) {
        if (arr1[i] > 0) {
            result[rIdx] = arr1[i] < arr2[i] ? arr2[i] + arr1[i] : arr1[i] + arr1[i];
            rIdx++;
        }
        if (arr1[i+1] > 0) {
            result[rIdx] = arr1[i+1] < arr2[i+1] ? arr2[i+1] + arr1[i+1] : arr1[i+1] + arr1[i+1];
            rIdx++;
        }
    }
    if (len % 2 && arr1[len - 1] > 0) {
        result[rIdx] = arr1[len - 1] < arr2[len - 1] ? arr2[len - 1] + arr1[len - 1] : arr1[len - 1] + arr1[len - 1];
    }
}