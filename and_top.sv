`include "and_intf.sv"
`include "and_test.sv"
`include "and_DUT.sv"
module and_top();

and_intf intfc();
and_dut dut(intfc);
and_test tb(intfc);
endmodule
