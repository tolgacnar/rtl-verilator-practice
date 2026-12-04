    #include "verilated.h"
    #include "Vmatrix_adder.h"
    #include <iostream>

    static void tick(Vmatrix_adder* dut) {
        dut->clk = 0;
        dut->eval();
        dut->clk = 1;
        dut->eval();
    }

    int main(int argc, char** argv) {
        Verilated::commandArgs(argc, argv);
        auto* dut = new Vmatrix_adder;
        
        dut->rst=1;
        tick(dut);
        dut->rst=0;

        struct TestCase {
            int a[4][4];  ;
            int b[4][4];
            int expected[4][4];
        };

        TestCase tests[] = {
            {
                {{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}, {13, 14, 15, 16}},
                {{16, 15, 14, 13}, {12, 11, 10, 9}, {8, 7, 6, 5}, {4, 3, 2, 1}},
                {{17, 17, 17, 17}, {17, 17, 17, 17}, {17, 17, 17, 17}, {17, 17, 17, 17}}
            },
            {
                {{0, -1, -2, -3}, {-4, -5, -6, -7}, {-8, -9, -10, -11}, {-12, -13, -14, -15}},
                {{15, 14, 13, 12}, {11, 10, 9, 8}, {7, 6, 5, 4}, {3, 2, 1, 0}},
                {{15, 13, 11, 9}, {7, 5, 3, 1}, {-1 , -3, -5, -7}, {-9, -11, -13, -15}}
            }
        };
        int failures = 0;
        for(auto& t: tests) {
            for(int i=0; i<4; ++i) {
                for(int j=0; j<4; ++j) {
                    dut->a[i][j] = t.a[i][j];
                    dut->b[i][j] = t.b[i][j];
                    tick(dut);
                    bool ok = (dut->sum[i][j] == t.expected[i][j]);
                    printf("a[%d][%d]=%d b[%d][%d]=%d sum[%d][%d]=%d expected[%d][%d]=%d %s\n",
                           i, j, dut->a[i][j], i, j, dut->b[i][j], i, j, dut->sum[i][j], i, j, t.expected[i][j], ok ? "OK" : "FAIL");
                    if(!ok) failures++;
                }

            }
            
        }
        delete dut; 
        if(failures) {
            printf("%d tests failed\n", failures);
            return 1;
        }
        printf("All tests passed\n");
        return 0;
    }