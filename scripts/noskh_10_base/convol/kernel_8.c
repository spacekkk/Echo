void convol(int n, int m, float *output, float *input, float *kernel) {
    if (n <= 0) return;
    if (m <= 0) return;
    
    int len = m;
    len &= ~1;
    long index = -1;
    for (int i = 0; i < n; ++i) {
        float sum = 0.0f;
        if (m == 1) {
            for (int j = 0; j < m; ++j) {
                long idx = i - j;
                if (idx >= 0) {
                    sum += input[idx] * kernel[j];
                }
            }
        } else {
            long idx = index;
            for (int j = 0; j < len; j += 2) {
                long idx1 = idx + 1;
                if (idx >= 0) {
                    float val = input[idx];
                    sum += val * kernel[j];
                }
                
                if (idx1 >= 0) {
                    float val = input[idx1];
                    sum += val * kernel[j + 1];
                }
                idx += 2;
                index -= 2;
            }
        }
        output[i] = sum;
        index++;
    }
}