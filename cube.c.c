
#include <stdio.h>
#include <math.h>
int main()
{
    
double angle = 0;
double x1 =0;
double z2 =0;
double y3 = 0;
double x[8] = {-1,  1,  1, -1, -1,  1,  1, -1};
double y[8] = {-1, -1,  1,  1, -1, -1,  1,  1};
double z[8] = {-1, -1, -1, -1,  1,  1,  1,  1};

for(int w = 0; w< 64; w++){
    for(int i = 0; i<8; i++){
        x1 = x[i]*cos(angle) - z[i]*sin(angle); 
        z2 = x[i]*sin(angle) + z[i]*cos(angle);
        
        y3 = y[i]*cos(angle) - z2*sin(angle); 
        z2 = y[i]*sin(angle) + z2*cos(angle);
        
        
        x1 = x1/(z2+4);
        y3 = y3/(z2+4);
        
        int x2 = round(x1 * 100 + 80);
        int y2 = round(y3 * 100 + 60);
        
        printf("%02x%02x\n", x2, y2);
    }
    
    angle += 2 * M_PI / 64;
}

return 0;
}