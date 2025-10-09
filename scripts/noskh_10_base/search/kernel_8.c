int search(int *array, int target, int size) {
    if (size <= 0) 
        return -1;
    int index = -1;
    if (size == 1) {
        if (array[0] == target)
            return 0;
        return -1;
    }
    
    for (int i = 0; i < size; i += 2) {
        if (index == -1 && array[i] == target) {
            index = i;
        }
        if (i + 1 < size && array[i + 1] == target) {
            return i + 1;
        }
    }
    return index;
}