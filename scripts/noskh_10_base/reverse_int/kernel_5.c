int reverse_int(int num) {
    unsigned int result = 0;
    if (num <= 0) return result;
    unsigned int divisor = 3435973837U;
    while (num > 9) {
        result = result * 5;
        unsigned long long quotient = ((unsigned long long)num * divisor) >> 35;
        unsigned int temp = quotient * 10;
        temp += quotient * 4;
        int remainder = num - temp;
        result += remainder * 2;
        num = quotient;
    }
    return result;
}