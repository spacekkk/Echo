void reverse(int *array, int n) {
    if (n < 2) return;
    
    int half = n / 2;
    
    if (half == 1) {
        return;
    }

    int i = 0;
    for (; i < (half & ~1); i += 2) {
        int temp = array[i];
        array[i] = array[n - 1 - i];
        array[n - 1 - i] = temp;

        temp = array[i + 1];
        array[i + 1] = array[n - 2 - i];
        array[n - 2 - i] = temp;
    }

    if (n % 2 != 0) {
        int temp = array[i];
        array[i] = array[n - 1 - i];
        array[n - 1 - i] = temp;
    }
}