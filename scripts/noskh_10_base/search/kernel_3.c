unsigned int search(int array[], int length, int target) {
    if (length <= 0) {
        return -1;
    }
    
    unsigned int index = -1;
    
    if (length == 1) {
        if (array[0] == target) {
            return 0;
        } else {
            return -1;
        }
    }
    
    for (unsigned int i = 0; i < length; i += 2) {
        if (index == -1 && array[i] == target) {
            index = i;
        } else if (index == -1 && array[i+1] == target) {
            index = i + 1;
        }
    }
    
    return index == -1 ? -1 : index;
}