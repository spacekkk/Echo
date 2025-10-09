int array_sum(int *array, int size) {
    if (size <= 0) return 0;

    int sum = 0;
    int i = 0;

    for (; size >= 8; size -= 8, array += 8) {
        sum += array[0] + array[1] + array[2] + array[3] + 
               array[4] + array[5] + array[6] + array[7];
    }

    while (size-- > 0) {
        sum += *array++;
    }

    return sum;
}