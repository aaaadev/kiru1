class kiru1_driver extends uvm_driver #(kiru1_item);
    `uvm_component_utils(kiru1_driver)

    virtual kiru1_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual kiru1_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "kiru1_if was not set in uvm_config_db")
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            seq_item_port.get_next_item(req);
            seq_item_port.item_done();
        end
    endtask
endclass
