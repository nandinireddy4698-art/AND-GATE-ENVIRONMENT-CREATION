`include "and_env.sv"
program and_test(and_intf.TB intf);
and_env ENV;
initial 
begin
ENV =new(intf);
ENV.env_run();
end
endprogram
