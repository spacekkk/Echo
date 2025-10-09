void w_vec(float* output, const float* input1, const float* input2, float alpha, int count) {
    if (count <= 0) return;

    int i = 0;
    if (count < 8) {
        while (i < count) {
            output[i] = alpha * input1[i] + input2[i];
            i++;
        }
        return;
    }

    int vec_count = count & -8;

    for (; i < vec_count; i += 8) {
        output[i] = alpha * input1[i] + input2[i];
        output[i+1] = alpha * input1[i+1] + input2[i+1];
        output[i+2] = alpha * input1[i+2] + input2[i+2];
        output[i+3] = alpha * input1[i+3] + input2[i+3];
        output[i+4] = alpha * input1[i+4] + input2[i+4];
        output[i+5] = alpha * input1[i+5] + input2[i+5];
        output[i+6] = alpha * input1[i+6] + input2[i+6];
        output[i+7] = alpha * input1[i+7] + input2[i+7];
    }

    for (; i < count; i++) {
        output[i] = alpha * input1[i] + input2[i];
    }
}