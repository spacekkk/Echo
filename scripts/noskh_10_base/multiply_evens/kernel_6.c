void multiply_evens(int* a, int* b, int* result, int size) {
    if (size <= 0) return;
    int i = 0;
    while (i <= size - 2) {
        int temp1 = a[i] - b[i];
        int temp2 = a[i+1] - b[i+1];
        if (temp1 % 2 == 0) {
            if (temp2 % 2 == 0) {
                *result = (*b) * temp1;
                *result = (*b) * temp2;
            } else {
                *result = (*b) * temp1;
            }
        } else if (temp2 % 2 == 0) {
            *result = (*b) * temp2;
        }
        i += 2;
    }
    if (i < size) {
        if ((a[i] - b[i]) % 2 == 0) {
            *result = (*b) * (a[i] - b[i]);
        }
    }
}