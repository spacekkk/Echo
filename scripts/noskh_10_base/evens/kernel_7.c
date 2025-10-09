void evens(int *source, int *dest, int n) {
    if (n <= 0) return;
    int count = 0;
    
    if (n == 1) {
        if (source[0] % 2 == 0) {
            dest[count++] = source[0];
        }
        return;
    }
    
    for (int i = 0; i < n - 1; i += 2) {
        if (source[i] % 2 == 0) {
            dest[count++] = source[i];
        }
        if (source[i + 1] % 2 == 0) {
            dest[count++] = source[i + 1];
        }
    }
    
    if (n % 2 != 0 && source[n - 1] % 2 == 0) {
        dest[count] = source[n - 1];
    }
}