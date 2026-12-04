#include <iostream>
#include "Vstreaming_mac_fsm.h"
#include "verilated.h"


static void tick(Vstreaming_mac_fsm* dut) {
    dut->clk = 0;
    dut->eval();
    dut->clk = 1;
    dut->eval();
}

int main(int argc, char** argv){
    Verilated::commandArgs(argc, argv);
    Vstreaming_mac_fsm* dut = new Vstreaming_mac_fsm;

    dut->rst = 1;
    tick(dut);
    dut->rst = 0;

    struct TestCase {
        int a[3];
        int b[3];
        int expected;
    };
    TestCase tests[] = {
        {{1, 2, 3},
        {-1, -2, -3},
        -14}    
};

int failures = 0;
for(const auto& test: tests) {
    dut->start = 1;
    tick(dut);
    for(int i=0; i<3; i++) {
        dut->a = test.a[i];
        dut->b = test.b[i]; 
        tick(dut);
    }
    tick(dut);
    dut->start = 0;
    bool ok = (dut->acc == test.expected && dut->done==1);
        printf("Test: a=[%d, %d, %d], b=[%d, %d, %d], expected=%d, got=%d -> %s\n", test.a[0], test.a[1], test.a[2], test.b[0], test.b[1], test.b[2], test.expected, dut->acc, ok ? "PASS" : "FAIL");
        if(!ok) failures++;

    }
}
