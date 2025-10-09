void vfill(int *arr, int value, int count) {
    if (count <= 0) return;
    int *ptr = arr;
    int i;

    for (i = 0; i < (count & ~7); i += 8) {
        ptr[i] = value;
        ptr[i+1] = value;
        ptr[i+2] = value;
        ptr[i+3] = value;
        ptr[i+4] = value;
        ptr[i+5] = value;
        ptr[i+6] = value;
        ptr[i+7] = value;
    }

    for (; i < count; ++i) {
        ptr[i] = value;
    }
}