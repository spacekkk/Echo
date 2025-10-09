void sort(int *array, int size) {
    if (size < 2) return;
    int i, j;
    int temp;

    for(i = 1; i < size; i += 2) {
        temp = array[i];
        for(j = i - 2; j >= 0 && array[j] > temp; j -= 2) {
            array[j + 2] = array[j];
        }
        array[j + 2] = temp;
    }

    for(i = 2; i < size; i += 2) {
        temp = array[i];
        for(j = i - 1; j >= 0 && array[j] > temp; j--) {
            array[j + 1] = array[j];
        }
        array[j + 1] = temp;
    }
}