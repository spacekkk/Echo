int search(int *array, int target, int count) {
    if (count <= 0) {
        return -1;
    }
    if (count == 1) {
        return (array[0] == target) ? 0 : -1;
    }
    int index = -1;
    for (int i = 0; i < count; i += 2) {
        if (index == -1 && array[i] == target) {
            index = i;
        } else if (array[i + 1] == target) {
            return i + 1;
        }
    }
    return index;
}