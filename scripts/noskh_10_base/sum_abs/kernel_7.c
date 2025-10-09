int sum_abs(int *arr, int length) {
    if (length <= 0) return 0;

    int sum = 0;
    int i = 0;

    for (; i + 7 < length; i += 8) {
        int temp[8];
        for (int j = 0; j < 8; ++j) {
            temp[j] = arr[i + j];
            if (temp[j] < 0) temp[j] = -temp[j];
        }
        for (int j = 0; j < 8; ++j) {
            sum += temp[j];
        }
    }
    
    for (; i < length; ++i) {
        int value = arr[i];
        if (value < 0) value = -value;
        sum += value;
    }
    
    return sum;
}