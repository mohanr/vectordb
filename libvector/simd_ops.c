#include "simd_ops.h"
#include "simd_distance.h"
#include <math.h>
#include <stddef.h>
#include <stdio.h>

// Function pointer for the normalization function
void (*simd_normalize_ptr)(float*, size_t);

// Fallback implementation for normalization
void normalize_fallback(float *vec, size_t len) {
    float sum = 0.0f;
    for (size_t i = 0; i < len; i++) {
        sum += vec[i] * vec[i];
    }
    float norm = sqrtf(sum);
    if (norm == 0.0f) return;
    for (size_t i = 0; i < len; i++) {
        vec[i] /= norm;
    }
}


void simd_normalize(float *vec, size_t len) {
    simd_normalize_ptr(vec, len);
}
