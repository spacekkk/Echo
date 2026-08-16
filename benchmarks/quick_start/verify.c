#include <stdio.h>

int func0(int a, int b);

int main(void) {
    struct {
        int a;
        int b;
        int expected;
    } cases[] = {
        {7, 5, 26},
        {0, 9, 9},
        {-4, 2, -10},
    };

    for (unsigned int i = 0; i < sizeof(cases) / sizeof(cases[0]); ++i) {
        int actual = func0(cases[i].a, cases[i].b);
        if (actual != cases[i].expected) {
            fprintf(stderr,
                    "case %u failed: func0(%d, %d) = %d, expected %d\n",
                    i, cases[i].a, cases[i].b, actual, cases[i].expected);
            return 1;
        }
    }

    puts("PASS: decompiled func0 passed all functional checks");
    return 0;
}
