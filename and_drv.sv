`include "and_base.sv"
class and_drv;
and_base pkt;
mailbox tx2drv,drv2sb;
virtual and_intf intf;

function new(and_base pkt,mailbox tx2drv,drv2sb,virtual and_intf intf);
this.pkt = pkt;
this.tx2drv = tx2drv;
this.drv2sb = drv2sb;
this.intf =intf;
endfunction

task drv_run();
begin
tx2drv.get(pkt);
intf.a = pkt.a;
intf.b = pkt.b;
drv2sb.put(pkt);
end
endtask
endclass