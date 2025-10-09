#include <stdint.h>

int array_sum(const int *arr, int n) {
    int sum = 0;
    
    if (n <= 0) return 0;
    
    int limit = n / 8 * 8;
    int i = 0;
    
    if (limit >= 8) {
        __m128i vsum = _mm_setzero_si128();
        __m128i vsum2 = _mm_setzero_si128();
        
        for (; i < limit; i += 8) {
            __m128i v0 = _mm_loadu_si128((__m128i*)(arr + i));
            __m128i v1 = _mm_loadu_si128((__m128i*)(arr + i + 4));
            vsum = _mm_add_epi32(vsum, v0);
            vsum2 = _mm_add_epi32(vsum2, v1);
        }
        
        vsum = _mm_add_epi32(vsum, vsum2);
        vsum = _mm_hadd_epi32(vsum, vsum);
        vsum = _mm_hadd_epi32(vsum, vsum);
        sum += _mm_cvtsi128_si32(vsum);
    }
    
    for (; i < n; i++) {
        sum += arr[i];
    }
    
    return sum;
}