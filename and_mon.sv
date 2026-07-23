`include "and_base.sv"
class and_mon;
and_base pkt;
mailbox mon2sb;
virtual and_intf intf;
function new(and_base pkt,mailbox mon2sb,virtual and_intf intf);
this.pkt = pkt;
this.mon2sb = mon2sb;
this.intf = intf;
endfunction

task mon_run();
begin
#5
pkt.y = intf.y;
mon2sb.put(pkt);
end
endtask
endclass