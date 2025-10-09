int sum_of_lists_multiplied_after_dividing_by_three(int* list1, int* list2, int length) {
    int i, sum = 0;
    for (i = 0; i < length; i++) {
        list1[i] = list1[i] / 3 + (list1[i] % 3 != 0);
    }
    for (i = 0; i < length; i++) {
        list1[i] *= list2[i];
    }
    for (i = 0; i < length; i++) {
        sum += list1[i];
    }
    return sum;
}