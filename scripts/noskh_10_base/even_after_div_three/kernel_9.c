int even_after_div_three(int *array, int n) {
    int count = 0;
    for (int i = 0; i < n; i++) {
        int value = array[i];
        int div3 = value / 3;
        if ((div3 & 1) == 0) {
            count += 1;
        }
    }
    return count;
}