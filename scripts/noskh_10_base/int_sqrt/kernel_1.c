unsigned int int_sqrt(unsigned int x) {
    if ((int)x < 0) {
        return 4294967295U;
    }
    unsigned int result = 4294967295U;
    unsigned int eax = 4294967295U;
    do {
        eax += 1;
        x = x - eax + result;
        result -= 1;
    } while ((int)result >= 0);
    return eax;
}