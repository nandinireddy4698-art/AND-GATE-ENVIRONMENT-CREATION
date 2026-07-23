`include "and_base.sv"
`include "and_tx.sv"
`include "and_drv.sv"
`include "and_mon.sv"
`include "and_sb.sv"
class and_env;
and_base pkt1,pkt2;
and_tx TX;
and_drv DRV;
and_mon MON;
and_sb SB;
mailbox tx2drv,drv2sb,mon2sb;
virtual and_intf intf;

function new(virtual and_intf intf);
pkt1 = new();
pkt2 = new();
tx2drv = new();
drv2sb = new();
mon2sb = new();

TX = new(pkt1,tx2drv);
DRV = new(pkt1,tx2drv,drv2sb,intf);
MON = new(pkt2,mon2sb,intf);
SB = new(pkt1,pkt2,drv2sb,mon2sb);
endfunction

task env_run();
repeat(10)
begin
fork
TX.tx_run();
DRV.drv_run();
MON.mon_run();
SB.sb_run();
join
end
endtask
endclass


