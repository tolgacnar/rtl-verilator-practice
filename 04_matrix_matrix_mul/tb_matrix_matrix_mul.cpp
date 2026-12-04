#include "Vmatrix_matrix_mul.h"
#include "verilated.h"
#include <iostream>

static void tick(Vmatrix_matrix_mul* dut) {
    dut->clk = 0;
    dut->eval();
    dut->clk = 1;
    dut->eval();
}

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    auto*dut = new Vmatrix_matrix_mul;

    dut->rst = 1;
    tick(dut);
    dut->rst = 0;
    
    struct TestCase {
        int a[3][3];
        int b[3][3];
        int expected[3][3];
    };

    TestCase tests[]= {
        {
            {{1,2,3},{4,5,6},{7,8,9}},
            {{9,8,7},{6,5,4},{3,2,1}},
            {{30,24,18},{84,69,54},{138,114,90}}
        },
        {
            {{1,0,0},{0,1,0},{0,0,1}},
            {{1,2,3},{4,5,6},{7,8,9}},
            {{1,2,3},{4,5,6},{7,8,9}}
        }



    };
    int faileures = 0;
    for(auto& t: tests) {
        for(int i=0; i<3; i++){
            for(int j=0; j<3; j++) {
                dut->a[i][j] = t.a[i][j];
                dut->b[i][j] = t.b[i][j];
                    

            }
        tick(dut);
        }
        for(int i=0; i<3; i++){
            for(int j=0; j<3; j++) {
                bool ok = (dut->mul[i][j] == t.expected[i][j]);
                printf("Test %d,%d: a=%d, b=%d, expected=%d, got=%d -> %s\n", i, j , t.a[i][j], t.b[i][j], t.expected[i][j], dut->mul[i][j], ok ? "PASS" : "FAIL");
                if(!ok) faileures++;
            }
        }
    }   
    delete dut;
    if(faileures) {
        printf("Total failures: %d\n", faileures);
        return 1;
    } else {
        printf("All tests passed!\n");
        return 0;    
    }

}