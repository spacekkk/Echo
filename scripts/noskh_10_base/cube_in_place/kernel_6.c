void cube_in_place(int *array, int n) {
    for (int i = 0; i < n; i++) {
        long long val = array[i];
        array[i] = val * val * val;
    }
}