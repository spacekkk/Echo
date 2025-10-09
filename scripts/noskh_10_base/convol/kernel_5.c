void convol(int n, int m, const float *input, const float *filter, float *output) {
    if (n <= 0) return;
    if (m <= 0) return;

    int limit = m & ~1;
    long outputIndex = 0, filterPos = -1;

    for (;;) {
        float sum = 0.0;
        if (m != 1) {
            int i = 0;
            for (; i < limit; i += 2) {
                sum += input[filterPos + i] * filter[i] + input[filterPos + i + 1] * filter[i + 1];
            }
            if (m & 1) {
                if (filterPos >= 0) {
                    sum += input[filterPos + i] * filter[i];
                }
            }
        } else {
            sum = input[filterPos] * filter[0];
        }

        output[outputIndex] = sum;
        outputIndex++;
        filterPos++;

        if (outputIndex == n) break;
    }
}