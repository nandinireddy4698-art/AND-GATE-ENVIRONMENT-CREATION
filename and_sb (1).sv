`include "and_base.sv"
class and_sb;
and_base pkt1,pkt2;
mailbox drv2sb,mon2sb;

function new(and_base pkt1,pkt2,mailbox drv2sb,mon2sb);
this.pkt1 = pkt1;
this.pkt2 = pkt2;
this.drv2sb = drv2sb;
this.mon2sb =mon2sb;
endfunction

task sb_run();
begin
drv2sb.get(pkt1);
mon2sb.get(pkt2);
if(pkt2.y == (pkt1.a & pkt1.b))
 $display("data matched");
else
 $display("data not matched");
end
endtask
endclass