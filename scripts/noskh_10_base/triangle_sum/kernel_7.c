#include <stdint.h>

int triangle_sum(int n) {
    int32_t sum = 0;
    int32_t limit = n - 3;
    
    if (n < 2 || limit == -1) {
        return sum;
    }

    int32_t cnt = n - 2;
    if (cnt >= 8) {
        int32_t block_cnt = cnt & ~7;
        int64_t u = block_cnt - 1;
        int32_t v = (block_cnt << 1) + 1;
        
        while (cnt >= block_cnt) {
            int32_t part_sum1 = (block_cnt - 1) * block_cnt / 2;
            int32_t part_sum2 = (u + v) * (block_cnt >> 3) / 2;
            sum += part_sum1 + part_sum2;
            
            block_cnt -= 8;
        }
        
        sum += (cnt * (cnt + 1) / 2);
        return sum;
    }

    for (int32_t i = 0; i <= limit; ++i) {
        sum += i;
    }
    sum += n + limit;
    
    return sum;
}