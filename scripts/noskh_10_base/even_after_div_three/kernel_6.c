int even_after_div_three(int* array, int length) {
    int count = 0;
    int i;
    for (i = 0; i < length; i++) {
        if (((array[i] / 3) & 1) == 0) {
            count++;
        }
    }
    return count;
}