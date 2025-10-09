void cube_in_place(int* arr, int n) {
    if (n <= 0) return;
    
    int n_aligned = n & ~7;
    int* end = arr + n_aligned;
    int* current = arr;
    
    if (n >= 8) {
        while (current != end) {
            for (int i = 0; i < 8; i++) {
                arr[i] = arr[i] * arr[i] * arr[i];
            }
            current += 8;
            arr = current;
        }
    }
    
    for (; current < arr + n; current++) {
        *current = (*current) * (*current) * (*current);
    }
}