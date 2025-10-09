void vmul(int *dest, const int *src1, const int *src2, size_t size) {
    size_t i;

    if (size <= 0)
        return;
    
    size_t unrolling_bound = size & ~7;
    
    for (i = 0; i < unrolling_bound; i += 8) {
        dest[i] = src1[i] * src2[i];
        dest[i+1] = src1[i+1] * src2[i+1];
        dest[i+2] = src1[i+2] * src2[i+2];
        dest[i+3] = src1[i+3] * src2[i+3];
        dest[i+4] = src1[i+4] * src2[i+4];
        dest[i+5] = src1[i+5] * src2[i+5];
        dest[i+6] = src1[i+6] * src2[i+6];
        dest[i+7] = src1[i+7] * src2[i+7];
    }
    
    for (; i < size; ++i) {
        dest[i] = src1[i] * src2[i];
    }
}