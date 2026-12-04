#include "Vadder.h"
#include <iostream>
#include <verilated.h>

static void tick (Vadder* dut){
    dut->clk = 0;
    dut->eval();
    dut->clk = 1;
    dut->eval();
}

int main(int argc, char** argv){
    Verilated::commandArgs(argc, argv);
    auto*dut = new Vadder;

    dut->rst = 1;
    tick(dut);
    dut->rst = 0;

    struct TestCase{
        uint32_t a;
        uint32_t b;
        uint32_t expected;
    };
    TestCase tests[]={
        {1, 2, 3},
        {0xFFFFFFFF, 1, 0},
        {0x7FFFFFFF, 1, 0x80000000},
        {0x80000000, 0x80000000, 0},
    };
    int failures = 0;
    for(auto& t: tests){
        dut->a = t.a;
        dut->b = t.b;
        tick(dut);
        bool ok =(dut->sum == t.expected);
        printf("a=%08X b=%08X sum=%08X expected=%08X %s\n", t.a, t.b, dut->sum, t.expected, ok ? "OK" : "FAIL");
        if(!ok) failures++;
    }
    delete dut;
    if(failures){
        printf("%d tests failed\n", failures);
        return 1;
    }
    printf ("All tests passed\n");
    return 0;
}