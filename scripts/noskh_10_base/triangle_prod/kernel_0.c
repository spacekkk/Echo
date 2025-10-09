int triangle_prod(int n) {
    int result = 1;
    if (n < 2) {
        return result;
    }
    
    int i = 1;
    for (; i < n; ++i) {
        int temp_sum = 0;
        for (int j = 0; j < i; ++j) {
            temp_sum += j;
        }
        result *= temp_sum;
    }
    
    return result;
}