void convol(int outSize, int kernelSize, float *signal, float *kernel, float *output) {
    if (outSize <= 0) return;
    if (kernelSize <= 0) return;

    int kernelBound = kernelSize & ~1; // kernelSize rounded down to even
    for (int outIndex = 0; outIndex < outSize; outIndex++) {
        float sum = 0.0f;

        if (kernelSize == 1) {
            for (int kIndex = 0; kIndex < kernelSize; kIndex++) {
                if ((outIndex - kIndex) >= 0) {
                    sum += signal[outIndex - kIndex] * kernel[kIndex];
                }
            }
        } else {
            int remainder = (int)((outSize - outIndex) < 2);
            int kIndex = 0;
            for (; kIndex < kernelBound; kIndex += 2) {
                if ((outIndex - kIndex) >= 0) {
                    sum += signal[outIndex - kIndex] * kernel[kIndex];
                    sum += signal[outIndex - kIndex - 1] * kernel[kIndex + 1];
                }
            }
            
            if ((outIndex - kIndex) >= 0) {
                if (!remainder) {
                    sum += signal[outIndex - kIndex] * kernel[kIndex];
                }
            }
            
            if ((outIndex - kernelBound) >= 0) {
                sum += signal[outIndex - kernelBound] * kernel[kernelBound];
            }
        }
        output[outIndex] = sum;
    }
}