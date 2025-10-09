int sum_abs(int *arr, int n) {
    if (n <= 0) return 0;
    
    int sum = 0;
    int limit = (n / 8) * 8;
    int i = 0;
    
    for (; i < limit; i += 8) {
        int abs_val0 = arr[i] < 0 ? -arr[i] : arr[i];
        int abs_val1 = arr[i+1] < 0 ? -arr[i+1] : arr[i+1];
        int abs_val2 = arr[i+2] < 0 ? -arr[i+2] : arr[i+2];
        int abs_val3 = arr[i+3] < 0 ? -arr[i+3] : arr[i+3];
        int abs_val4 = arr[i+4] < 0 ? -arr[i+4] : arr[i+4];
        int abs_val5 = arr[i+5] < 0 ? -arr[i+5] : arr[i+5];
        int abs_val6 = arr[i+6] < 0 ? -arr[i+6] : arr[i+6];
        int abs_val7 = arr[i+7] < 0 ? -arr[i+7] : arr[i+7];
        
        sum += abs_val0 + abs_val1 + abs_val2 + abs_val3;
        sum += abs_val4 + abs_val5 + abs_val6 + abs_val7;
    }
    
    for (; i < n; ++i) {
        int abs_val = arr[i] < 0 ? -arr[i] : arr[i];
        sum += abs_val;
    }
    
    return sum;
}