int sum_elts(int *arr, int n) {
    int sum = 0;
    if (n <= 0) return 0;
    
    int index = 0;
    int simd_count = n / 8;
    int remaining = n % 8;
    
    // SIMD sum loop
    for (int i = 0; i < simd_count; i++) {
        for (int j = 0; j < 8; j++) {
            sum += arr[index + j];
        }
        index += 8;
    }
    
    // Handle remaining elements
    for (int k = 0; k < remaining; k++) {
        sum += arr[index + k];
    }

    return sum;
}