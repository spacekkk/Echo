void evens(int *input, int *output, int n) {
    if (n <= 0) 
        return;

    int i = 0, count = 0;
    for (; i <= n - 2; i += 2) {
        if (input[i] % 2 == 0) {
            output[count++] = input[i];
        }
        if (input[i + 1] % 2 == 0) {
            output[count++] = input[i + 1];
        }
    }

    if (i < n && input[i] % 2 == 0) {
        output[count++] = input[i];
    }
}