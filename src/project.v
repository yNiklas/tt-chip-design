/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_yniklas_ma (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  assign uio_out = 0;
  assign uio_oe  = 0;
  reg[7:0] a;
  reg[7:0] b;
  reg[7:0] c;
  reg[1:0] d;
  reg[7:0] z;

  always @(posedge clk or negedge rst_n) begin
    if (rst_n == 0) begin
      d <= 2'b00;
    end else if (d == 2'b00) begin
      a <= ui_in;
      d <= 2'b01;
    end else if (d == 2'b01) begin
      b <= ui_in;
      d <= 2'b10;
    end else if (d == 2'b10) begin
      c <= ui_in;
      d <= 2'b11;
    end else begin
      z <= (a*b) + c;
      d <= 2'b00;
    end
  end

  assign uo_out = z;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, rst_n, 1'b0};

endmodule
