module tb;

    reg clk;
    reg rst;
    reg start;
    reg water_full;

    wire valve_on;
    wire motor_on;
    wire drain_on;
    wire spin_on;
    wire done;

    Washing_machine dut(
        .clk(clk),
        .rst(rst),
        .start(start),
        .water_full(water_full),
        .valve_on(valve_on),
        .motor_on(motor_on),
        .drain_on(drain_on),
        .spin_on(spin_on),
        .done(done)
    );

    
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        start = 0;
        water_full = 0;

        #10 rst = 0;

        #10 start = 1;

        #20 water_full = 1;

        #200 $finish;

    end

endmodule
