void reverse(int* array, int n) {
    if (n < 2) {
        return;
    }

    int half = n / 2;
    int full_rounds = half & ~1;
    int i = 0;

    while (i != full_rounds) {
        int temp = array[i];
        array[i] = array[n - 1 - i];
        array[n - 1 - i] = temp;

        temp = array[i + 1];
        array[i + 1] = array[n - 2 - i];
        array[n - 2 - i] = temp;

        i += 2;
    }
    
    if (half & 1) {
        int temp = array[i];
        array[i] = array[n - 1 - i];
        array[n - 1 - i] = temp;
    }
}