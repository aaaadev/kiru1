class kiru1_base_test extends uvm_test;
    `uvm_component_utils(kiru1_base_test)

    kiru1_env env;
    virtual kiru1_if vif;

    function new(string name = "kiru1_base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = kiru1_env::type_id::create("env", this);
        if (!uvm_config_db#(virtual kiru1_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "kiru1_if was not set in uvm_config_db")
    endfunction

    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        @(posedge vif.clk);
        while (vif.rst) @(posedge vif.clk);
        repeat (5) @(posedge vif.clk);
        phase.drop_objection(this);
    endtask
endclass

class kiru1_smoke_test extends kiru1_base_test;
    `uvm_component_utils(kiru1_smoke_test)

    function new(string name = "kiru1_smoke_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        kiru1_smoke_seq seq;
        phase.raise_objection(this);
        @(posedge vif.clk);
        while (vif.rst) @(posedge vif.clk);
        seq = kiru1_smoke_seq::type_id::create("seq");
        seq.start(env.agent.sqr);
        repeat (5) @(posedge vif.clk);
        phase.drop_objection(this);
    endtask
endclass
