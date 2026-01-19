#include "simd_distance.h"
// #include <immintrin.h>
#include <math.h>
#include <stddef.h>
#include <stdio.h>


// Fallback implementations
float euclidean_fallback(const float* a, const float* b, size_t n) {
    float sum = 0.0f;
    for (size_t i = 0; i < n; i++) {
        float diff = a[i] - b[i];
        sum += diff * diff;
    }
    return sqrtf(sum);
}

float squared_euclidean_fallback(const float* a, const float* b, size_t n) {
    float sum = 0.0f;
    for (size_t i = 0; i < n; i++) {
        float diff = a[i] - b[i];
        sum += diff * diff;
    }
    return sum;
}


float manhattan_fallback(const float* a, const float* b, size_t n) {
    float sum = 0.0f;
    for (size_t i = 0; i < n; i++) {
        sum += fabsf(a[i] - b[i]);
    }
    return sum;
}

float cosine_distance_fallback(const float* a, const float* b, size_t n) {
    float dot = 0.0f;
    float norm_a = 0.0f;
    float norm_b = 0.0f;
    for (size_t i = 0; i < n; i++) {
        dot += a[i] * b[i];
        norm_a += a[i] * a[i];
        norm_b += b[i] * b[i];
    }
    float normA = sqrtf(norm_a);
    float normB = sqrtf(norm_b);
    if (normA == 0.0f || normB == 0.0f) {
        return 1.0f;
    }
    float cosine_similarity = dot / (normA * normB);
    if (cosine_similarity > 1.0f) cosine_similarity = 1.0f;
    if (cosine_similarity < -1.0f) cosine_similarity = -1.0f;
    return 1.0f - cosine_similarity;
}

// Function pointers for distance functions
float (*simd_euclidean_ptr)(const float*, const float*, size_t)=euclidean_fallback;
float (*simd_squared_euclidean_ptr)(const float*, const float*, size_t)=squared_euclidean_fallback;
float (*simd_manhattan_ptr)(const float*, const float*, size_t)=manhattan_fallback;
float (*simd_cosine_distance_ptr)(const float*, const float*, size_t)=cosine_distance_fallback;

void init_distance_functions(int support_level) {
    fprintf(stderr,"%d",support_level);
    switch (support_level) {
        case 2: // TODO
            fprintf(stderr,"%d",support_level);
            break;
        case 1: // TODO
            fprintf(stderr,"%d",support_level);
            break;
        default: // Fallback
            fprintf(stderr,"%d",support_level);
            simd_euclidean_ptr = euclidean_fallback;
            simd_squared_euclidean_ptr = squared_euclidean_fallback;
            simd_manhattan_ptr = manhattan_fallback;
            simd_cosine_distance_ptr = cosine_distance_fallback;
            break;
    }
            fprintf(stderr,"%d",support_level);
}

// Public functions
float simd_euclidean(const float* a, const float* b, size_t n) {
    return simd_euclidean_ptr(a, b, n);
}

float simd_squared_euclidean(const float* a, const float* b, size_t n) {
    return simd_squared_euclidean_ptr(a, b, n);
}

float simd_manhattan(const float* a, const float* b, size_t n) {
    return simd_manhattan_ptr(a, b, n);
}

float simd_cosine_distance(const float* a, const float* b, size_t n) {
    return simd_cosine_distance_ptr(a, b, n);
}
