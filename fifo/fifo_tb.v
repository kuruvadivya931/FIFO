`timescale 1ns/1ps

module fifo_tb;

    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    fifo uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write task
    task write_data(input [7:0] data);
    begin
        @(negedge clk);
        wr_en = 1'b1;
        rd_en = 1'b0;
        data_in = data;

        @(negedge clk);
        wr_en = 1'b0;

        $display("WRITE: Data = %h | Full = %b | Empty = %b",
                 data, full, empty);
    end
    endtask

    // Read task
    task read_data;
    begin
        @(negedge clk);
        wr_en = 1'b0;
        rd_en = 1'b1;

        @(negedge clk);
        rd_en = 1'b0;

        $display("READ : Data = %h | Full = %b | Empty = %b",
                 data_out, full, empty);
    end
    endtask

    initial begin

        clk = 0;
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #10;
        reset = 0;

        // Write four values
        write_data(8'hA1);
        write_data(8'hB2);
        write_data(8'hC3);
        write_data(8'hD4);

        // Read values
        read_data;
        read_data;
        read_data;
        read_data;

        #20;

        $finish;

    end

endmodule