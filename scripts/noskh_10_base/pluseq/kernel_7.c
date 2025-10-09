void pluseq(int *dest, const int *src, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int unalignedElements = n & 3;
    
    for (; i < unalignedElements; i++) {
        dest[i] += src[i];
    }
    
    int alignedElements = n - unalignedElements;
    
    if (alignedElements >= 8) {
        int alignedLoops = alignedElements / 8;
        
        for (int j = 0; j < alignedLoops; j++) {
            dest[i] += src[i];
            dest[i+1] += src[i+1];
            dest[i+2] += src[i+2];
            dest[i+3] += src[i+3];
            dest[i+4] += src[i+4];
            dest[i+5] += src[i+5];
            dest[i+6] += src[i+6];
            dest[i+7] += src[i+7];
            i += 8;
        }
    }
    
    for (; i < n; i++) {
        dest[i] += src[i];
    }
}