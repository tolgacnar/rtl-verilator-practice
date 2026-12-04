#include "verilated.h"
#include "Vmatrix_scaler_mul.h"
#include <iostream>


static void tick(Vmatrix_scaler_mul *dut) {
    dut->clk = 0;
    dut->eval();
    dut->clk = 1;
    dut->eval();
}

int main(int argc, char **argv) {
    Verilated::commandArgs(argc, argv);
    auto* dut = new Vmatrix_scaler_mul;

    dut->rst = 1;
    tick(dut);
    dut->rst = 0;

    struct TestCase {
        int a[3][3];
        int b;
        int expected[3][3];
    };
    TestCase tests[] = {
        {{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, 2, {{2, 4, 6}, {8, 10, 12}, {14, 16, 18}}},
        {{{-1, -2, -3}, {-4, -5, -6}, {-7, -8, -9}}, -1, {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}},
        {{{0, 0, 0}, {0, 0, 0}, {0, 0, 0}}, 5, {{0, 0, 0}, {0, 0, 0}, {0, 0, 0}}}
    };
    int failures = 0;
    for (const auto& test : tests) {
        for (int i =0 ; i < 3 ; i++) {
            for (int j= 0; j < 3 ; j++) {
                dut->a[i][j] = test.a[i][j];
                dut->b = test.b;
                tick(dut);
                bool ok = (dut->sum[i][j] == test.expected[i][j]);
                printf("Test %d,%d: a=%d, b=%d, expected=%d, got=%d -> %s\n", i, j , test.a[i][j], test.b, test.expected[i][j], dut->sum[i][j], ok ? "PASS" : "FAIL");
                if (!ok) failures++;
            }
        }
    }
    delete dut;
    if (failures){

        printf("Total failures: %d\n", failures);
        return 1;

    }else {
        printf("All tests passed!\n");
        return 0;
    }
}