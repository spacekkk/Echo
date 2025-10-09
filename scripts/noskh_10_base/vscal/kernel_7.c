void vscal(int *array, int scale, int len) {
    if (len <= 0) return;
    
    int i;
    for (i = 0; i <= len - 8; i += 8) {
        array[i] *= scale;
        array[i+1] *= scale;
        array[i+2] *= scale;
        array[i+3] *= scale;
        array[i+4] *= scale;
        array[i+5] *= scale;
        array[i+6] *= scale;
        array[i+7] *= scale;
    }

    for (; i < len; i++) {
        array[i] *= scale;
    }
}