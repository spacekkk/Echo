void norm(float* input, float* output, int length) {
    if (length <= 0) {
        return;
    }

    float sum = 0.0;
    for (int i = 0; i < length; i++) {
        sum += input[i];
    }

    if (sum == 0.0) {
        return;
    }

    for (int i = 0; i < length; i++) {
        output[i] = input[i] / sum;
    }
}