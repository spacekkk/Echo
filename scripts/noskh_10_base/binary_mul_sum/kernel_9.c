int binary_mul_sum(int *arr1, int *arr2, int len) {
    if (len <= 0) return 0;
    int sum = 0;
    int i = 0;
    
    if (len >= 8) {
        int loop_unroll_end = (len / 8) * 8;
        for (i = 0; i < loop_unroll_end; i += 8) {
            arr2[i] += arr1[i];
            sum += arr1[i] * arr2[i];
            
            arr2[i+1] += arr1[i+1];
            sum += arr1[i+1] * arr2[i+1];
            
            arr2[i+2] += arr1[i+2];
            sum += arr1[i+2] * arr2[i+2];
            
            arr2[i+3] += arr1[i+3];
            sum += arr1[i+3] * arr2[i+3];
            
            arr2[i+4] += arr1[i+4];
            sum += arr1[i+4] * arr2[i+4];
            
            arr2[i+5] += arr1[i+5];
            sum += arr1[i+5] * arr2[i+5];
            
            arr2[i+6] += arr1[i+6];
            sum += arr1[i+6] * arr2[i+6];
            
            arr2[i+7] += arr1[i+7];
            sum += arr1[i+7] * arr2[i+7];
        }
    }

    for (; i < len; i++) {
        arr2[i] += arr1[i];
        sum += arr1[i] * arr2[i];
    }

    return sum;
}