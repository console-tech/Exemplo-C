#include <shape.h>
#include <stdio.h>

// static para ser acessivel apenas por este arquivo
static const double PI = 3.14159;

void print_shape( Shape *self ) {
    printf( "Shape X: %f,  Y:%f\n", self->x, self->y );
}

double calculate_the_radius( Shape *self ) {
    return self->x * self->y * PI;
}