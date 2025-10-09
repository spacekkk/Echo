unsigned int int_sqrt(unsigned int x) {
    unsigned int eax = 4294967295U;
    if ((int)x < 0) return eax;
    unsigned int ecx = 4294967295U;
    while ((int)(x - eax + ecx) >= 0) {
        eax++;
        x -= eax;
        x += ecx;
        ecx--;
    }
    return eax;
}