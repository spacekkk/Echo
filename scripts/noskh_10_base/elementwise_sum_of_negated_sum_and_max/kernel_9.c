void elementwise_sum_of_negated_sum_and_max(const int *input1, const int *input2, int *output, int size) {
    int temp[4] = {1};
    for (int i = 0; i < size; i++) {
        temp[i % 4] = temp[i % 4] - input1[i];
    }

    for (int i = 0; i < size; i++) {
        int negated_sum = temp[i % 4];
        int max_val = (input1[i] > input2[i]) ? input1[i] : input2[i];
        output[i] = negated_sum + max_val;
    }
}