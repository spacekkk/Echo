int sum_elts(int *arr, int n) {
    if (n <= 0) {
        return 0;
    }
    
    int total_sum = 0;
    int i = 0;

    if (n >= 8) {
        int num_chunks = n / 8;
        int remainder = n % 8;
        
        for (int c = 0; c < num_chunks; ++c) {
            total_sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3];
            total_sum += arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
            i += 8;
        }

        arr += i;
        n = remainder;
    }
    
    while (i < n) {
        total_sum += arr[i];
        i++;
    }

    return total_sum;
}