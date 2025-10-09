void muleq(int* dest, int* src, int count) {
    if (count <= 0) return;
    
    int remainder = count % 8;
    int aligned_count = count - remainder;
    for (int i = 0; i < aligned_count; i += 4) {
        dest[i] *= src[i];
        dest[i + 1] *= src[i + 1];
        dest[i + 2] *= src[i + 2];
        dest[i + 3] *= src[i + 3];
    }

    for (int i = aligned_count; i < count; ++i) {
        dest[i] *= src[i];
    }
}