float len_sq(float *arr, int len) {
    float sum = 0.0f;
    int i;
    if (len <= 0) 
        return sum;
    
    int limit = len & ~3;
    for (i = 0; i < limit; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    
    for (; i < len; i++) {
        sum += arr[i] * arr[i];
    }
    
    return sum;
}