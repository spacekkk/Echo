void multiply_evens(int *array1, int *array2, int *result, int length) {
    if (length <= 0) return;
    
    if (length == 1) {
        int diff = array1[0] - array2[0];
        if ((diff & 1) == 0) { 
            *result = diff * array2[0]; 
        }
        return;
    }

    int n = length & ~1;
    for (int i = 0; i < n; i += 2) {
        int diff1 = array1[i] - array2[i];
        int diff2 = array1[i + 1] - array2[i + 1];
        
        if ((diff1 & 1) == 0) {
            *result = diff1 * array2[0];
        } else if ((diff2 & 1) == 0) {
            *result = diff2 * array2[0];
        }
    }

    if (n != length) {
        int diff = array1[length - 1] - array2[length - 1];
        if ((diff & 1) == 0) {
            *result = diff * array2[0];
        }
    }
}