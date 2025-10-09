void vfill(int *arr, int value, int count) {
    int i = 0;
    if (count <= 0) return;
    if (count < 8) {
        for (; i < count; i++) {
            arr[i] = value;
        }
    } else {
        int aligned_bounds = count & -8;
        for (; i < aligned_bounds; i += 8) {
            arr[i] = value;
            arr[i+1] = value;
            arr[i+2] = value;
            arr[i+3] = value;
            arr[i+4] = value;
            arr[i+5] = value;
            arr[i+6] = value;
            arr[i+7] = value;
        }
        for (; i < count; i++) {
            arr[i] = value;
        }
    }
}