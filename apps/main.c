#include <stdio.h>
#include "shape.h"
#include "sum.h"

int main( int argc, char *argv[] ) {

    printf( "Welcome to my exemple C\n" ); 

    Shape shape;
    
    shape.x = 12.3;
    shape.y = 14.1;

    print_shape( &shape );

    printf( "radius: %f\n", calculate_the_radius( &shape ) );

    printf( "%d", sum( 1, 2) ); 

    return 0;
}