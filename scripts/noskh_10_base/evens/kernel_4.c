void evens(int *input, int *output, int n) {
    if (n <= 0) {
        return;
    }

    int i, j = 0;

    for (i = 0; i < n - 1; i += 2) {
        if (input[i] % 2 == 0) {
            output[j++] = input[i];
            if (input[i + 1] % 2 == 0) {
                output[j++] = input[i + 1];
            }
        } else if (input[i + 1] % 2 == 0) {
            output[j++] = input[i + 1];
        }
    }

    if (i < n && input[i] % 2 == 0) {
        output[j++] = input[i];
    }
}