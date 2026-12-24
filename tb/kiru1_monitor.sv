class kiru1_monitor extends uvm_monitor;
    `uvm_component_utils(kiru1_monitor)

    virtual kiru1_if vif;
    uvm_analysis_port #(kiru1_item) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual kiru1_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "kiru1_if was not set in uvm_config_db")
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            @(posedge vif.clk);
        end
    endtask
endclass
