int even_after_div_three(int *arr, int len) {
    int count = 0;
    for (int i = 0; i < len; i++) {
        if ((arr[i] / 3) % 2 == 0) {
            count++;
        }
    }
    return count;
}