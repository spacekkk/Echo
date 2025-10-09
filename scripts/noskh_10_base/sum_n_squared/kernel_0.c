int sum_n_squared(int n) {
    if (n <= 0) {
        return 0;
    }
    
    int a = n;
    int b = a - 1;
    int c = a - 2;
    int result = a * (b * c + 1) / 3;
    
    return result;
}