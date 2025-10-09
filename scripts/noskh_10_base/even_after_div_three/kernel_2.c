int even_after_div_three(int *arr, int size) {
    int count = 0;
    if (size <= 0) return 0;
    for (int i = 0; i < size; i++) {
        if (((arr[i] / 3) % 2) == 0) {
            count++;
        }
    }
    return count;
}