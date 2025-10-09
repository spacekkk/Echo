void evens(int *input, int *output, int n) {
    if (n <= 0) return;
    if (n == 1) {
        if ((input[0] & 1) == 0)
            output[0] = input[0];
        return;
    }

    int count = 0;
    for (int i = 0; i <= n - 2; i += 2) {
        if ((input[i] & 1) == 0) {
            output[count++] = input[i];
        }
        if ((input[i + 1] & 1) == 0) {
            output[count++] = input[i + 1];
        }
    }
    
    if ((n & 1) && ((input[n - 1] & 1) == 0))
        output[count] = input[n - 1];
}