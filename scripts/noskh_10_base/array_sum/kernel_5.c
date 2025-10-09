int array_sum(int *arr, int n) {
    int sum = 0;
    if (n <= 0) return 0;
    
    int full_blocks = n / 8 * 8;
    int rem_elements = n % 8;

    for (int i = 0; i < full_blocks; i += 8) {
        sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3]
             + arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
    }

    for (int i = full_blocks; i < full_blocks + rem_elements; i++) {
        sum += arr[i];
    }
    
    return sum;
}