void cube_in_place(int *arr, int n) {
    int i = 0;
    while (i < n) {
        int value = arr[i];
        arr[i] = value * value * value;
        i++;
    }
}