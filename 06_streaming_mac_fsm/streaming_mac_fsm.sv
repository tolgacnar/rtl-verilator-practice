module streaming_mac_fsm #(
    parameter WIDTH =32,
    parameter LENGTH = 3
)(
    input logic clk,
    input logic rst,
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] acc,
    output logic done,
    input logic start
    

);
    typedef enum logic [1:0] {IDLE, RUNNING, DONE} state_t;
    state_t state;
    logic [WIDTH-1:0] count;
    always_ff @(posedge clk) begin
        if(rst) begin
            state <= IDLE;
            acc <= 0;
            count <=0;
            done <=0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0 ;
                    if(start) begin 
                        state <= RUNNING;
                        acc<=0;
                        count<=0;
                    end
                end
                RUNNING: begin
                    acc<= acc+a*b;
                    count <= count+1;
                    if(count==LENGTH-1)
                        state<=DONE;
                end
                DONE: begin
                    done <= 1;
                end
                default: state <=IDLE;
            endcase
                
        end
    end
endmodule


