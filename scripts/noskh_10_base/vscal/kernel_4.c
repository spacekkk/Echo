void vscal(int *array, int scalar, int length) {
    if (length <= 0) return;
    
    int aligned_length = length - (length % 8); 
    for (int i = 0; i < aligned_length; i += 8) {
        array[i]     *= scalar;
        array[i + 1] *= scalar;
        array[i + 2] *= scalar;
        array[i + 3] *= scalar;
        array[i + 4] *= scalar;
        array[i + 5] *= scalar;
        array[i + 6] *= scalar;
        array[i + 7] *= scalar;
    }

    for (int i = aligned_length; i < length; i++) {
        array[i] *= scalar;
    }
}