module PIPO #(parameter W=32) (data_in,load,clk,data_out);
  input [W-1:0] data_in;
  input load,clk;
  output reg [W-1:0] data_out;
  always @(posedge clk) 
    if(load) data_out <= data_in;

endmodule

module MUX #(parameter W=32)(in0,in1,sel,out);
  input [W-1:0]in0,in1;
  input sel;
  output [W-1:0]out;
  
  assign out = sel ? in1 : in0;
    
endmodule

module compare #(parameter W=32)(data0,data1,lt,gt,eq);
  input [W-1:0] data0,data1;
  output lt,gt,eq;
  
  assign lt = data0 < data1;
  assign gt = data0 > data1;
  assign eq = data0 == data1;
  
endmodule

module sub #(parameter W=32)(in0,in1,sOut);
  input [W-1:0]in0,in1;
  output reg [W-1:0] sOut;
  
  always@(*) begin
    sOut <= in0 - in1;
  end
endmodule
