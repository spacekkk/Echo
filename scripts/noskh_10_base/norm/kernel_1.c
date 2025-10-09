void norm(float *input, float *output, int len) {
    if (len <= 0) return;

    float sum = 0.0f;
    int i;
    for (i = 0; i < len / 8 * 8; i += 8) {
        sum += input[i] + input[i + 1] + input[i + 2] + input[i + 3] +
               input[i + 4] + input[i + 5] + input[i + 6] + input[i + 7];
    }
    for (; i < len; ++i) {
        sum += input[i];
    }

    if (sum == 0.0f) return;

    for (i = 0; i < len / 4 * 4; i += 4) {
        output[i] = input[i] / sum;
        output[i + 1] = input[i + 1] / sum;
        output[i + 2] = input[i + 2] / sum;
        output[i + 3] = input[i + 3] / sum;
    }
    for (; i < len; ++i) {
        output[i] = input[i] / sum;
    }
}