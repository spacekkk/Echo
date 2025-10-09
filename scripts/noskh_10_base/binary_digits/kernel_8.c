int binary_digits(int input) {
    int result = 1;
    if (input < 2)
        return result;
    int temp = input;
    while (temp > 3) {
        result++;
        temp >>= 1;
    }
    return result;
}