void voffset(int *array, int offset, int count) {
    if (count <= 0) return;
    
    int i = 0;
    
    if (count >= 8) {
        int aligned_count = count & -8;
        
        for (i = 0; i < aligned_count; i += 8) {
            array[i] += offset;
            array[i + 1] += offset;
            array[i + 2] += offset;
            array[i + 3] += offset;
            array[i + 4] += offset;
            array[i + 5] += offset;
            array[i + 6] += offset;
            array[i + 7] += offset;
        }
        
        if (count & 1) {
            array[i] += offset;
            array[i + 1] += offset;
            i += 2;
        }
    }
    
    while (i < count) {
        array[i] += offset;
        ++i;
    }
}