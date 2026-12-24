typedef uvm_sequencer #(kiru1_item) kiru1_sequencer;

class kiru1_agent extends uvm_agent;
    `uvm_component_utils(kiru1_agent)

    kiru1_driver    drv;
    kiru1_monitor   mon;
    kiru1_sequencer sqr;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon = kiru1_monitor::type_id::create("mon", this);
        if (get_is_active() == UVM_ACTIVE) begin
            drv = kiru1_driver::type_id::create("drv", this);
            sqr = kiru1_sequencer::type_id::create("sqr", this);
        end
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (get_is_active() == UVM_ACTIVE)
            drv.seq_item_port.connect(sqr.seq_item_export);
    endfunction
endclass
