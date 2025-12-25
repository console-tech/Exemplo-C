#ifndef SHAPE_H
#define SHAPE_H

#include <stdlib.h>

typedef struct {
    double x;
    double y; 
} Shape;

void print_shape( Shape *self );

double calculate_the_radius( Shape *self );

#endif // SHAPE_H