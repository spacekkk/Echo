void norm(float *restrict input, float *restrict output, int n) {
    if (n <= 0) return;

    int vec_elements = n & -8;
    float sum = 0.0f;
    
    for (int i = 0; i < vec_elements; i += 8) {
        sum += input[i];
        sum += input[i + 1];
        sum += input[i + 2];
        sum += input[i + 3];
        sum += input[i + 4];
        sum += input[i + 5];
        sum += input[i + 6];
        sum += input[i + 7];
    }

    for (int i = vec_elements; i < n; i++) {
        sum += input[i];
    }
    
    if (n <= 4) {
        for (int i = 0; i < n; i++) {
            output[i] = input[i] / sum;
        }
        return;
    }

    int unroll_limit = n & -4;
    int scalar_index = unroll_limit;

    for (int i = 0; i < unroll_limit; i += 4) {
        output[i] = input[i] / sum;
        output[i + 1] = input[i + 1] / sum;
        output[i + 2] = input[i + 2] / sum;
        output[i + 3] = input[i + 3] / sum;
    }

    for (int i = scalar_index; i < n; i++) {
        output[i] = input[i] / sum;
    }
}