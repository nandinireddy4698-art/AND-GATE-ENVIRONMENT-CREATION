interface and_intf();

logic a,b;
logic y;

modport DUT (input a,b, output y);
modport TB (input y, output a,b);

endinterface
