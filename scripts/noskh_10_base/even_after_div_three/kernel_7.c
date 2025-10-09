int even_after_div_three(int *arr, int size) {
    int count = 0;
    for (int i = 0; i < size; ++i) {
        int num = arr[i];
        num = (num / 3) - (!((num & 1) && (num % 3 == 0)));
        count += (num % 2 == 0);
    }
    return count;
}