void diveq(int *array1, int *array2, int count) {
    if (count <= 0)
        return;
    
    int n = count;
    
    if (n != 1) {
        int i;
        for (i = 0; i < (n & ~1); i += 2) {
            array1[i] /= array2[i];
            array1[i+1] /= array2[i+1];
        }
        
        if (n & 1) {
            array1[i] /= array2[i];
        }
    } else {
        *array1 /= *array2;
    }
}